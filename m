Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155635;
	b=K/XWPoRTyUY1r+DLw8WWJabmJbkKjoe9rfv7UTrbTjPuVilLbDDMnSOvRKea94vuBh+a
	 WzmVhu7zsMMtGRhHORWfhEZvYP6wfEUAC+XdzUooDKrA0siMIsNZ1QAaBH5fd0DkunP6u
	 jqSjTlnRIIS3J2FR5qpGoY23v+9Xzdote0mLdlPqOAFPdEOI8TVjHjBBR/i5RpOnTR1HP
	 a10hDOBzzQMk/3CjD2HDVaq6BXlcpg3vRvradirIMPvhlUaJFZKDc1umAMV6RPb9D/CfM
	 bGXPUBbBub3frKF8xAQh0/JjJGn9HUX/AkMKz50bi0cNmKPMD8uCg66nci0u/uZUy0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155635;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ap7A/3fwtZ7sdCfh3J0d9TQqHYuTkxTiOFFyc4phwAU=;
	b=ueoph0ovRSTjxxG27VvAeWuwPSVFUWhpqKpGRr9d2b4vq0TAgAcQQPA63yOi1zMBq9ms
	 zY17/9Y9/HL0xOmWHtnK4xYY3j3mmc/KwZpyS0i/7avR1DvfmlbkpjfEAD1GZU/GSDqHU
	 LZB4Avy908Ib7y4M4+N1AVtzZYMLqu7BJ9imxO+ru5IY0qHLVnlt4PfNkT7cVltmuaiPH
	 R4mSMEumGPl2MDszu45IkdS6A3/Xo1WM7LZc1nIl57P9bSQNvKPIAprNXGVn0uov8mlkE
	 xhuvFwguSWb1D9XARcxrOg/WK2wXtMlNZ7sbL5i9HSaNGIkiTuBSzKtOHUKAaO1X3sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hSGf+N2q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D041606A6A7;
	Sun, 13 Dec 2026 09:53:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hSGf+N2q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F29471F00936;
	Sun, 13 Dec 2026 09:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797155634;
	bh=Ap7A/3fwtZ7sdCfh3J0d9TQqHYuTkxTiOFFyc4phwAU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hSGf+N2q7DCF/FeO/r8IM50XrBMX12I2FFlp1Im9Qn/TzcE6dcpNRizgj4QOgrzMn
	 2kiAZ/zVBHNaSFUtb/jX6cwPFxjOLdfUyz9rIWM5vv2hHjuaZwdnCgWWHS15dEfyYy
	 VMJDR7/aQy1PHoRM7u7CpW9lpde2/Xhtld4Njh75Ysj/gS1EVX8jRjNjRPAr92QFGx
	 RaH77ct7C5aO7sQkLXLRSpRFCLEbhxwBSOKExz6TcZkEGe+7RgDMWYTFiluqmxU0C2
	 0v1SIXYvii6/RvVT5z/AwmolD7FcTod8z8FBqD476jZccy4lYnyJA6fA1v4pqvIveu
	 68LVjn6eR+HIg==
Subject:
 Re: [PATCH 3/3] selftests/bpf: Test empty UDP datagram through sockmap
From: netdev-bot+sashiko@kernel.org
To: yangfeng59949@163.com
Cc: john.fastabend@gmail.com, jakub@cloudflare.com, jiayuan.chen@linux.dev,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, cong.wang@bytedance.com, ast@kernel.org,
 netdev@vger.kernel.org, bpf@vger.kernel.org
Date: Sun, 13 Dec 2026 09:53:53 +0000
Message-ID: <179715563351.3136.3490524123685368674@kernel.org>
In-Reply-To: <20261209093013.813650-4-yangfeng59949@163.com>
References: <20261209093013.813650-4-yangfeng59949@163.com>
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

- [Low] Neither new subtest runs the ingress branch of the
  sk_psock_backlog() fix from the companion commit "bpf, sockmap: Do not…
- [Low] selftests/bpf: double close in
  test_sockmap_udp_empty_datagram_redir()

--

selftests/bpf: Test empty UDP datagram through sockmap

This commit adds two sockmap_basic subtests that send a zero length UDP
datagram to a sockmap socket. One uses an SK_PASS verdict program and the
other redirects to a second socket with flags 0. It also adds a
prog_skb_verdict_egress program to test_sockmap_pass_prog.c.

> diff --git a/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c b/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c
> index 1fef6ec2ba7ae..14fdf92d28ae9 100644
> --- a/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c
> +++ b/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c
> @@ -1325,6 +1325,132 @@ static void test_sockmap_multi_channels(int sotype)
>  	test_sockmap_pass_prog__destroy(skel);
>  }
>  
> +static void test_sockmap_udp_empty_datagram(void)
> +{

[ ... ]

> +	err = bpf_prog_attach(bpf_program__fd(skel->progs.prog_skb_verdict),
> +			      map, BPF_SK_SKB_STREAM_VERDICT, 0);

[ ... ]

> +static void test_sockmap_udp_empty_datagram_redir(void)
> +{

[ ... ]

> +	err = bpf_prog_attach(bpf_program__fd(skel->progs.prog_skb_verdict_egress),
> +			      map, BPF_SK_SKB_STREAM_VERDICT, 0);
> +	if (!ASSERT_OK(err, "bpf_prog_attach verdict"))
> +		goto end;

[Severity: Low]
Can this error path close c0 and p0 twice?

create_socket_pairs() first calls create_pair() for c0/p0. If the
second create_pair() for c1/p1 then fails, the helper closes *c0 and
*p0 but does not reset them to -1. This branch then jumps to end, where
c0 >= 0 and p0 >= 0 are still true, so close(c0) and close(p0) run a
second time on descriptors that are already closed.

In a normal test_progs run the second close() probably just fails with
EBADF. If those descriptor numbers have been reused in the meantime,
though, the cleanup would close a descriptor this test does not own.

test_sockmap_no_verdict_fionread() avoids this by jumping past the
socket close() calls when create_socket_pairs() fails. Could this test
do the same, or just destroy the skeleton and return?

Another option is to reset *c0 and *p0 to -1 inside
create_socket_pairs() after closing them. That would also fix the
existing callers that use the same goto end pattern, such as
test_sockmap_multi_channels(). Which approach would you prefer?

[Severity: Low]
Do these two subtests cover the ingress half of the sk_psock_backlog()
change in "bpf, sockmap: Do not stop forwarding on a skb without data"?

That commit names two cases where sk_psock_handle_skb() returns zero. The
first is egress through skb_send_sock(). The second is ingress, where
sk_psock_skb_ingress_enqueue() queues an empty sk_msg and returns
copied == len == 0.

In test_sockmap_udp_empty_datagram(), prog_skb_verdict returns SK_PASS.
When the empty datagram arrives, psock->ingress_skb is already empty
because the baseline datagram has been received. So sk_psock_verdict_apply()
calls sk_psock_skb_ingress_self() directly. That returns 0, and the skb
never reaches the backlog worker. This subtest only exercises the
udp_bpf_recvmsg() change.

In test_sockmap_udp_empty_datagram_redir(), prog_skb_verdict_egress
redirects with flags 0. p1's backlog therefore runs with ingress == false.
It only reaches the egress len == 0 shortcut in sk_psock_handle_skb() and
the new break in sk_psock_backlog():

    if (!ret && !len)
        break;

The worker's ingress path is never reached by the new tests:

sk_psock_backlog()
  sk_psock_handle_skb(..., ingress=true)
    sk_psock_skb_ingress()
      sk_psock_skb_ingress_enqueue()   /* take_ref, skb_get() */

That path also covers the target's udp_bpf_recvmsg() consuming the empty
msg.

Suppose the backlog break were later narrowed to !ingress, or the ingress
handling of a queued empty skb regressed. Wouldn't both new subtests still
pass?

The commit message says it covers "both ways an empty datagram reaches a
sockmap UDP socket", but the BPF_F_INGRESS redirect case is not tested.

The skeleton already has prog_skb_verdict_ingress, which redirects to slot 1
with BPF_F_INGRESS. Could a third subtest use it to check that p1 gets a
zero length read and then the datagram that follows?

[ ... ]

> +	if (test__start_subtest("sockmap udp empty datagram"))
> +		test_sockmap_udp_empty_datagram();
> +	if (test__start_subtest("sockmap udp empty datagram redir"))
> +		test_sockmap_udp_empty_datagram_redir();
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209093013.813650-1-yangfeng59949%40163.com
