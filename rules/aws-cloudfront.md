# AWS CloudFront rules

These rules apply to any work with AWS CloudFront: distributions, CloudFront Functions, Lambda@Edge and the caches in front of them.

Also read and follow [aws.md](aws.md).

- Give each version of a CloudFront Function its own name with the version in it, such as `add-headers-1-3-2`, instead of publishing new code over one function. CloudFront Functions have no version pinning, so publishing switches all live traffic to the new code at once. With a name for each version, old and new can run side by side while the rollout moves distributions across one at a time, and switching back is a matter of pointing at the old name.
- Give files served through CloudFront, or any other CDN, names that change with their content, such as a build hash in the path: `/js/<build-hash>/app.js`. A new build then gets new URLs, so users get the new files straight away and nothing needs clearing from the cache. Uploading a new file under the same name doesn't update the cache: CloudFront keeps serving the old copy until its cache time runs out, or until someone clears it with an invalidation.
- Test a new or changed CloudFront distribution with its real host name before that name's DNS points at it, so problems are found before users reach it. For example, test `api.example.com` while its DNS still points at the old setup:
    1. Find the IP addresses of the distribution's own CloudFront domain, which looks like `d111111abcdef8.cloudfront.net`:

        ```bash
        dig +short d111111abcdef8.cloudfront.net
        ```

    2. Send a request for the real host name to one of those addresses:

        ```bash
        curl -sI --resolve api.example.com:443:<ip-from-dig> https://api.example.com/<path>
        ```

        `--resolve` tells curl to use that IP address for `api.example.com` and skip DNS. Everything else in the request is the same as a real user's.
    3. Check the response: the status code, and the `x-cache` and `x-amz-cf-pop` headers, which show that CloudFront answered and from which location. A certificate error here means the distribution's certificate doesn't cover the host name.
- Don't test by sending `-H "Host: api.example.com"` to `d111111abcdef8.cloudfront.net`. CloudFront picks the distribution by the `Host` header, but over HTTPS it also checks that the name the TLS connection was opened for matches the `Host` header. With `-H`, the connection is opened for `d111111abcdef8.cloudfront.net` while the header says `api.example.com`, so CloudFront rejects the request with a 421 error. `--resolve` keeps both the same.
- Make the origin behind a CloudFront distribution accept requests only from that distribution. Otherwise anyone who finds the origin's address can skip CloudFront, and its WAF rules and caching with it. Use the right method for the origin:
    - **S3 bucket:** origin access control (OAC). CloudFront signs its requests, and the bucket policy allows only that distribution. Don't use the older origin access identity (OAI).
    - **Load balancer or other public origin:** CloudFront adds a secret custom header, and the load balancer forwards only requests that carry it, answering 403 to the rest. Also limit its security group to the CloudFront managed prefix list, `com.amazonaws.global.cloudfront.origin-facing`. That list covers every CloudFront distribution, including other AWS customers', so it is used alongside the header, never in its place.
    - **Origin in a VPC:** a VPC origin in a private subnet, which has no public address at all.
