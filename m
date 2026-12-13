Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797132027;
	b=H3J9achQ+39EbEnkP56BqGExYjX+VZXlrFv5OzfE1mwTOAWWVnhLkV6iIlsxa7Ouf9eQ
	 18rlTy7eAcAsqUq+cF/OYk9UA7ahhpt8hDmi6vEqGcb5uTMGJQB31N5R7ZjpUxSrdQ5Pi
	 hRvfCeyjtvzWwf3+egJkwFJcSNzpnGo9VEogLX0VT5/32pHTc1UjY2OEEpgOWiOsNidSS
	 0KJj6C/Q/JqigHSAPhItZGtMQe7sm6MbrnGejfc/440NFtVd8cmGNcAg0CAgHFsrOQcYT
	 irsKBkS4U8JXg5rjaPp34YGum0wo4MciQ6BzqWj9mqtECEDB8abtEK7j16+Rp+31TdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797132027;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6uyu7IEcDTldavKfH/cv1HwBny2W/k4IE48VUnki4Sg=;
	b=Kc7FAcY5US07Lef03XNcusTHYFUOo1XQEcYr+gYFtJNjHsgy61YLPHsaubVaUfu9HeiB
	 kGsz4dlPS5/OrhF0E+xTOQ1yLX5MQGrpmeQ5AOhWl9GMUwXH0s6xdNiHIE2kpnFbAON+h
	 CSVPAFZFP7JMcnsLb3m3lga9AiYRvayVLivOygHVoDI9Wa+geOufODntNzn6FGloxbJYo
	 4rfQpfTgjnfyoAGVD8iQxHg33IkQ5eAUbv/nhakbXAuMcP6vHOenj6VrMBbxGxpgS2v3n
	 u914WZeWM+GdBGHbLZL2mqkKj+79RDvTu9GJCqgzrFYF4CErukVoct7hxHqtxjyZqaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HzAWA+6F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 962F1606A31D;
	Sun, 13 Dec 2026 03:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HzAWA+6F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 257EA1F00936;
	Sun, 13 Dec 2026 03:20:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797132027;
	bh=6uyu7IEcDTldavKfH/cv1HwBny2W/k4IE48VUnki4Sg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HzAWA+6FK9alaQD6Eg5MIMGK1Jj1ixOOXdz24ISaUb9DcaJzBcZnRJQ4usfJgpmf2
	 QvPb4h3555JfuPw88tskNRwnYAVjAHwjh0zrO3ukny6+iqSbd0VxNsh9gh3d51SlF1
	 7WkIRIr6V1VehY1Y6kas1musuAQ8z9RcjW1QcXZnMuPBK99QC1DWMtjeNZqZfw2HPz
	 GzPra1qlk+dRem2oPHAkAV8UfON7NRaV42o3VVBu1XNZl/MOz13irqcJ1osmRMawuI
	 1OQHue7d6pJDBBh7kNWvFlyiA4gp4iF3Z9uzVrT1BLluovx2jGiiiFnMAeK0kq0ixa
	 FZdNK3r/smAQw==
Subject:
 Re: [PATCH net v4 6/9] net: skbuff, skmsg, strparser: reject unreadable frags
From: netdev-bot+sashiko@kernel.org
To: tavip@google.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 almasrymina@google.com, narcisav.kernel@gmail.com, sdf@fomichev.me,
 kaiyuanz@google.com, dsahern@kernel.org, idosch@nvidia.com,
 john.fastabend@gmail.com, jakub@cloudflare.com, jiayuan.chen@linux.dev,
 sd@queasysnail.net, ilias.apalodimas@linaro.org, hawk@kernel.org,
 herbert@gondor.apana.org.au, ecree.xilinx@gmail.com, bpf@vger.kernel.org
Date: Sun, 13 Dec 2026 03:20:25 +0000
Message-ID: <179713202568.3136.2154727809799606907@kernel.org>
In-Reply-To: <a6163c52c7d179697f5159f68dccc42fa455dd90.1797037761.git.tavip@google.com>
References: <a6163c52c7d179697f5159f68dccc42fa455dd90.1797037761.git.tavip@google.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The kernel-doc for skb_to_sgvec() in net/core/skbuff.c still says
  the function "Returns either the number of scatterlist items used, or…
- [Low] skmsg: dead skb_frags_readable() check in
  sk_psock_skb_ingress_enqueue()

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the same bug
  class it fixes stays open on the TCP-MD5 and TCP-AO receive paths.

--

net: skbuff, skmsg, strparser: reject unreadable frags

This patch stops __skb_to_sgvec(), __skb_send_sock(), sockmap ingress,
strparser and skb_try_coalesce() from treating net_iov frags as
CPU-accessible struct pages. On unreadable skbs these paths now return
-EFAULT or refuse to proceed. The goal is to keep skb->unreadable uniform
across an skb and its frag_list.

> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 8ac7ad1378a12..351cb65237047 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c

[ ... ]

> @@ -5391,6 +5395,9 @@ __skb_to_sgvec(struct sk_buff *skb, struct scatterlist *sg, int offset, int len,
>  		offset += copy;
>  	}
>
> +	if (unlikely(!skb_frags_readable(skb)))
> +		return -EFAULT;
> +

[Severity: Low]
Should the kernel-doc for skb_to_sgvec() be updated to cover this new
return value? It still says:

 *	region of the buffer space attached to a socket buffer. Returns either
 *	the number of scatterlist items used, or -EMSGSIZE if the contents
 *	could not fit.

skb_to_sgvec() passes the -EFAULT through unchanged:

	if (nsg <= 0)
		return nsg;

sk_psock_skb_ingress_enqueue() now relies on telling -EMSGSIZE apart from
other errors. Going only by the documented contract, its
num_sge != -EMSGSIZE branch would look like dead code.

[Severity: High]
This is a pre-existing issue, not one introduced by this patch. The same
class of bug looks like it is still open on the TCP-MD5 and TCP-AO receive
paths.

tcp_md5_hash_skb_data() in net/ipv4/tcp.c walks every paged frag and
kmaps it without checking skb_frags_readable():

	skb_frag_foreach_page(f, skb_frag_off(f), skb_frag_size(f),
			      p, p_off, p_len, copied) {
		vaddr = kmap_local_page(p);
		md5_update(ctx, vaddr + p_off, p_len);
		kunmap_local(vaddr);
	}

tcp_ao_hash_skb_data() in net/ipv4/tcp_ao.c does the same thing and passes
the result to tcp_ao_mac_update().

For a net_iov frag, skb_frag_page() returns NULL. That means p is a NULL
struct page plus a page offset, and kmap_local_page(p) turns it into a wild
kernel virtual address that is then read.

tcp_inbound_md5_hash() computes the hash over the whole received skb before
it compares the signature:

	if (family == AF_INET)
		tcp_v4_md5_hash_skb(newhash, key, NULL, skb);
	else
		tp->af_specific->calc_md5_hash(newhash, key, NULL, skb);
	if (crypto_memneq(hash_location, newhash, 16)) {

The call chain is:

tcp_v4_rcv()/tcp_v6_rcv()
  tcp_inbound_hash()
    tcp_inbound_md5_hash()
      tcp_v4_md5_hash_skb()
        tcp_md5_hash_skb_data()
          kmap_local_page(p)

For TCP-AO, tcp_ao_hash_skb() reaches tcp_ao_hash_skb_data() the same way.

Take a devmem or io_uring zcrx steered flow with header split, where the
payload sits in net_iov frags, and a socket in that flow that has an MD5 or
AO key. Could a remote peer oops the machine in softirq just by sending a
payload-carrying segment with a bogus MD5 option? The signature is only
checked after the frag walk.

The series covers __skb_to_sgvec(), __skb_send_sock(), skmsg, strparser,
GRO, defrag, ip_frag_next and tls_strp, but not these hashing helpers.
Should tcp_md5_hash_skb_data() and tcp_ao_hash_skb_data() also bail out on
unreadable skbs?

[ ... ]

> diff --git a/net/core/skmsg.c b/net/core/skmsg.c
> index 4089901a95812..9818f1703c267 100644
> --- a/net/core/skmsg.c
> +++ b/net/core/skmsg.c
> @@ -554,16 +554,22 @@ static int sk_psock_skb_ingress_enqueue(struct sk_buff *skb,
>  {
>  	int num_sge, copied;
>
> -	/* skb_to_sgvec will fail when the total number of fragments in
> -	 * frag_list and frags exceeds MAX_MSG_FRAGS. For example, the
> -	 * caller may aggregate multiple skbs.
> +	/* skb_to_sgvec will fail with -EMSGSIZE when the total number of
> +	 * fragments in frag_list and frags exceeds MAX_MSG_FRAGS, or with
> +	 * -EFAULT when the range touches unreadable fragments.
>  	 */
>  	num_sge = skb_to_sgvec(skb, msg->sg.data, off, len);
>  	if (num_sge < 0) {
> +		if (num_sge != -EMSGSIZE)
> +			return num_sge;
> +

[Severity: Low]
Can this check ever trigger?

skb_to_sgvec() always calls __skb_to_sgvec() with recursion_level 0,
so the recursion_level >= 24 test cannot fire at the top level. For an
unreadable skb, __skb_to_sgvec() then has only two outcomes:

 - the whole range fits in the linear head, and it returns a positive
   count, or
 - it reaches the new skb_frags_readable() test and returns -EFAULT.

The only other sources of -EMSGSIZE are the sg_is_last() checks in the
nr_frags and frag_list loops, and both loops sit behind that test.

So when num_sge == -EMSGSIZE reaches this point, skb_frags_readable(skb)
is already known to be true, and the -EFAULT return here cannot be hit.
For an unreadable skb, the num_sge != -EMSGSIZE branch just above has
already passed the -EFAULT back to the caller.

There is no runtime effect. However, the check suggests to readers that
skb_to_sgvec() can return -EMSGSIZE for an unreadable skb, and the
__skb_to_sgvec() change in this same patch rules that out.

Was this meant as a guard to keep skb_linearize() away from net_iov
frags in case __skb_to_sgvec() changes later? If so, would a short
comment saying that help? Otherwise, could the check simply be dropped?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797037761.git.tavip%40google.com
