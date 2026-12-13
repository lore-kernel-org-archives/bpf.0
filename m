Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197266;
	b=nmAP/AG+HFUfW8zyQd4b6MSTwda9V9EpLln4O7ejc2V+/4byONqUjVNhlSZsB5W2RuEV
	 a1ZJgc73FCNzlavPXXDf1A6qUmGxhkV+uuQnQuwe6wRpVOcq+oyVX8t/6lbzmSo6TeDlx
	 1tBbuQo9kXyPBHuXesuzdzboTP+w3u/2katPW2dlRacFyo3VRfWdiBCYCQA0zVAWTn9c8
	 VOvcQurqAyi7RmJaRnNfEkvNToAEOPOvjo+uC1V0Lex88T1EM7w7Y0Ds+cbYLiep1JNYP
	 7KIac4tk4dGi9AdJ/tqCxg5xNXQ6rHDT1CpOnhldfivVZzSXjUoF207AwgfwUKugJqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197266;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Cuk0NAcgjSqhiPLSYSyFXR+dXvx88Q36XfjgpsaAzt4=;
	b=z9BuV5KUN7W/uZ//qlgjLeO3tXccgsVHD742OCB2b37ID5mYuQ24dXxrNyz3WYKkCjDm
	 sCgAAmDGlnO4YGDp0nZRS5UqPNch4yTFK4Ez4HJ4YwsjlIs9/y0sApiwXfkzJuFH/lZPq
	 rdtmVYffin3EeSmC4d/6DlBrjrpPbgUXivR7LilDfBsMj5NPSqKAZy4nyN9VkKO4bsfyW
	 RBt6RHWuo853oY2xtPcXY1SGJdKeybP3n4k9zFW26glpAU3qX+lm6p9uwq1x7359irhmR
	 2xTws3s23AqMhGwdCxjblRMVEoBm0znN7ISOB32RWVoLH9pmAONbzVQZN3EQVAMKgdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aa2GvIjl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9848B606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 21:27:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aa2GvIjl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F1F91F00936;
	Sun, 13 Dec 2026 21:27:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197266;
	bh=Cuk0NAcgjSqhiPLSYSyFXR+dXvx88Q36XfjgpsaAzt4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Aa2GvIjl3fmSpqjfLoBM7uaSe2JSaYGeGcv0vYUDeZy5F03viFNBUUfcTHcyhgTeB
	 24tYa8VzHS6t0lx4rVKT6DVbx2L6TBU614oWAOJEJzaVnIgNxKxcDt4OkYSeoB0Qpr
	 dmvZ0VNmSu7Qu8Q9z4+qhZELtrBakPVVuT1JmsLY3VLAa8XDs9D9Tztu8zbhM5TvfL
	 J9xR84LcQXjmirox0dy+yqv9FW5sRby4HHCf5xlOIe72fl0nFD+ox8qbEblpln18DD
	 l+GMup3kYmSfrnDUy9HVUOfat3c9WVkumEyuEc5Qkwj0TDLl3EHBIo09J3JRrpO0NN
	 4vfnADeCk4s4Q==
Message-ID: <sashiko-outbox-267286@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 11/12] selftests/bpf: test XDP multi
 attachments
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolay Aleksandrov" <razor@blackwall.org>, bpf@vger.kernel.org
In-Reply-To: <20261213211334.3483437-12-razor@blackwall.org>
References: <20261213211334.3483437-1-razor@blackwall.org>
 <20261213211334.3483437-12-razor@blackwall.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 21:27:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/bpf: xdp_redirect() redirects sync_rx() marker in
  test_redirect()
--

commit bf5d9cf6653e234aacb54ec3b0dc81baa3a745d7
Author: Nikolay Aleksandrov <razor@blackwall.org>

selftests/bpf: test XDP multi attachments

This commit adds BPF selftests exercising XDP multi link attachments,
ordering, queries, updates, redirects, fragments, and teardown on a veth
pair.

> diff --git a/tools/testing/selftests/bpf/progs/test_xdp_multi.c b/tools/t=
esting/selftests/bpf/progs/test_xdp_multi.c
> new file mode 100644
> index 0000000000000..b0128daa8eb87
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/test_xdp_multi.c

[ ... ]

> +SEC("xdp")
> +int xdp_redirect(struct xdp_md *ctx)
> +{
> +	return bpf_redirect(redirect_ifindex, 0);
> +}
> +
> +SEC("xdp")
> +int xdp_redirect_next(struct xdp_md *ctx)
> +{
> +	if (is_test(ctx))
> +		__sync_fetch_and_add(&next_hits, 1);
> +	return bpf_redirect_map(&empty_devmap, 0, XDP_NEXT);
> +}
> +
> +SEC("tcx/ingress")
> +int tc_count(struct __sk_buff *skb)
> +{
> +	if (skb->protocol =3D=3D bpf_htons(TEST_PROTO))
> +		__sync_fetch_and_add(&passed[skb->ifindex =3D=3D out_ifindex], 1);
> +	else if (skb->protocol =3D=3D bpf_htons(MARK_PROTO))
> +		__sync_fetch_and_add(&marks, 1);
> +	return TCX_PASS;
> +}

[Severity: Medium]
Does xdp_redirect() divert the sync_rx() MARK_PROTO frame to xp0 instead
of letting it pass to xdpm1 TC ingress?

In test_redirect(), xdp_redirect() runs after xdp_redirect_next() on
xdpm1, and tc_count() is attached to both xdpm1 and xp1.  Because
xdp_redirect() does not check is_test(ctx), the MARK_PROTO frame sent by
sync_rx() is redirected to xp0 instead of reaching xdpm1 TC ingress.

tc_count() then increments marks on xp1 without checking
skb->ifindex !=3D out_ifindex, so sync_rx() completes without draining
xdpm1 TC ingress before the not-delivered-at-ingress check.

Returning XDP_PASS when !is_test(ctx) in xdp_redirect() and only
counting marks when skb->ifindex !=3D out_ifindex in tc_count() would keep
the synchronization barrier on xdpm1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213211334.3483=
437-1-razor@blackwall.org?part=3D11
