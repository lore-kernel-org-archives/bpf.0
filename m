Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240963;
	b=2nJb7aFVN8MjbJUmKHDXWXrWX/NtWhRdArJPU3KFh5Q/0i1Gb6iopBoHIgMkeCV5oJB1
	 WZZ/e0vKdi5Vzu0pPegIIk3TvGlrRmtFnzlSOsZNZ0IHwdeixX9VyKbxvHiW0KY0hRhs1
	 I1TDDC2zkW3t/HRz1zIvg6JCRzx3+ZN/UEoXGd4wVJTNuRFBPV3yELQ/SkUSQxHF8urAD
	 bDbTFBsxJ5NihJ52NBDWmKQRdARrEtXQnZ3sSMP90vSXCn9ldSZYyqzoTy01B6B4RHHvk
	 uN27qj1ra7RpPamj4dc6EZlEvzCusypZQCghOrHFx8sojE7fmlIjPaUzGwCF2ow22sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240963;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=KCWPGI8lCLFhb9lS796Uk2qSI1iwU+p1yiq350yK8PQ=;
	b=pAnnX3E52BlNxbrmz9Udh+0jZe32hLiljp7Qzj9vnxa+aFnGQBWN4rPn9sht2yrWxJLw
	 6JJ4rPaLYoxnfAebJu1E3eihIYVbxDyzeCzUlCQBOR39DKzL0WAW3DyW4jEVrg773Opxg
	 K5bAK66rKofpjjJ8dIsP0eddcbhtctj0irIUBCEwcX3Y7P1vcNSU7YtevkoHFJe1jFknF
	 q+dKdtMnDjC1HfxGfhstmUCI64FN8N2W2lJSnQUjeGowDnHfjqYUa9Z6HnOvd+S2sqQpk
	 gpkrK5648VgDou1VTnX/gfjC034hMpRurJq9q4KYv7hEFWN6Y7TpDud0xXIkr6uKtdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X1IeqxNm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1931606A686;
	Mon, 14 Dec 2026 09:36:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X1IeqxNm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C79BB1F00936;
	Mon, 14 Dec 2026 09:36:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240962;
	bh=KCWPGI8lCLFhb9lS796Uk2qSI1iwU+p1yiq350yK8PQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=X1IeqxNmPDGi8cfROuerYyJauRdjVnPgGEQKriuIHh4rkrnWfz0Swi2CSixYK2u36
	 ohD54tLD2AWTRVc8PqkatoqOPP+y1p7tEiEBSbtFxzLf05ObqJ//hBOUESQRPc4UV5
	 1lUK01Xo0D59HI/kzLfulkAGAaQ/0lnXrsxq5dBBb92LUnQqhOnfbr7XXUFZnHqyUR
	 3S3KIAX7g6vyf6CPzIVnp7NtIo664r6yYcX9l1c6BYDB/C0bCCbnyqyEzxF+15syjt
	 eH7XCv0pfr0Wt5YaUojlBuEeBXfaR0BYlK5sYkFggp/hx3uSwchbaX9Sj7sm6M2n22
	 zoyNyMiNQXBOg==
Subject:
 Re: [PATCH v2 3/3] selftests/bpf: Test empty UDP datagram through sockmap
From: netdev-bot+sashiko@kernel.org
To: yangfeng59949@163.com
Cc: john.fastabend@gmail.com, jakub@cloudflare.com, jiayuan.chen@linux.dev,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, cong.wang@bytedance.com, ast@kernel.org,
 netdev@vger.kernel.org, bpf@vger.kernel.org
Date: Mon, 14 Dec 2026 09:36:01 +0000
Message-ID: <179724096127.3136.2786057384172154580@kernel.org>
In-Reply-To: <20261210080717.714793-4-yangfeng59949@163.com>
References: <20261210080717.714793-4-yangfeng59949@163.com>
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

- [Low] The new selftests never send an empty UDP datagram through the
  ingress=true branch of sk_psock_backlog().

--

selftests/bpf: Test empty UDP datagram through sockmap

This adds two sockmap_basic subtests that send a zero length UDP datagram
through a sockmap socket. One uses an SK_PASS verdict program on the
receiving socket. The other uses a new egress redirect verdict program and
checks that the redirect target keeps forwarding after the empty datagram.

> selftests/bpf: Test empty UDP datagram through sockmap
>
> Cover both ways an empty datagram reaches a sockmap UDP socket.

[ ... ]

> diff --git a/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c b/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c
> index 1fef6ec2ba7ae..aaddb0daad05d 100644
> --- a/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c
> +++ b/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c

[ ... ]

> +static void test_sockmap_udp_empty_datagram_redir(void)
> +{

[ ... ]

> +	map = bpf_map__fd(skel->maps.sock_map_rx);
> +
> +	err = bpf_prog_attach(bpf_program__fd(skel->progs.prog_skb_verdict_egress),
> +			      map, BPF_SK_SKB_STREAM_VERDICT, 0);

[Severity: Low]
Do these two subtests cover the ingress half of the sk_psock_backlog()
fix? This is a test coverage gap, not a runtime bug.

The earlier patch in the series, "bpf, sockmap: Do not stop forwarding on
a skb without data", fixes both the egress case and the ingress case with
one check in sk_psock_backlog():

net/core/skmsg.c:sk_psock_backlog() {
    ...
				if (!ret && !len)
					break;
				/* Hard errors break pipe and stop xmit. */
				sk_psock_report_error(psock, ret ? -ret : EPIPE);
				sk_psock_clear_state(psock, SK_PSOCK_TX_ENABLED);
    ...
}

The SK_PASS subtest, test_sockmap_udp_empty_datagram(), never reaches the
backlog. When ingress_skb is empty, sk_psock_verdict_apply() delivers the
skb directly:

net/core/skmsg.c:sk_psock_verdict_apply() {
    ...
			err = sk_psock_skb_ingress_self(psock, skb, off, len, false);
		}
		if (err < 0) {
    ...
}

For len == 0 this returns 0, so the skb is never queued to the workqueue.
That subtest only covers the udp_bpf_recvmsg() change.

This subtest redirects with flags 0. In the backlog it only takes the
!ingress branch of sk_psock_handle_skb().

An empty skb reaches sk_psock_backlog() with ingress set when it is
redirected with BPF_F_INGRESS to another socket. In that case
sk_psock_handle_skb()->sk_psock_skb_ingress() returns 0. If that branch of
the fix regressed, the redirect target would get EPIPE and lose
SK_PSOCK_TX_ENABLED, and both new subtests would still pass.

The commit message says "Cover both ways an empty datagram reaches a
sockmap UDP socket", but redirect to ingress is a third reachable way.
It is also the path the ingress half of the backlog fix handles.

prog_skb_verdict_ingress in test_sockmap_pass_prog.c already does this
redirect:

	return bpf_sk_redirect_map(skb, &sock_map_rx, one, BPF_F_INGRESS);

Could a variant be added that attaches prog_skb_verdict_ingress, sends an
empty datagram and then an 8 byte datagram from c0, and checks that p1
returns 0 and then 8 bytes with no error?

> +	if (!ASSERT_OK(err, "bpf_prog_attach verdict"))
> +		goto end;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210080717.714793-1-yangfeng59949%40163.com
