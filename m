Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929152;
	b=ugxxjarbXg4dcbJPhq2+XAgXP1JTips4cCIP73E3aUbpsJ2QzCPHIAiubDi9TCs1yxyy
	 YaH0Z0sYoK3M5lY2YRZPldYBmYcKswBllnvo7w0j1XThQQCVpiYPbgpBa0FHoVu6Q0TCy
	 P4eRtQoumc1lGJtv5ZfZvhgYJ0VowIugW7V1WGj+mYzhjC3Q5txcbmiblwRLTMzlXMmEk
	 bFNryDIR7/2iFBImJHcv2g2AeULdtVpNfuTAOnNnxajk52WVuwSRGxKWJoUrM/HfW5sKe
	 6ny7isfswIEhpc1wxeMDwuCHamns5mPBCAC2vv8FEls/J3xCu50PPc1/5qSOekaLfiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929152;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=MRbbof56z7XHx+SbgiLA5QZZWis66iqNnnSQLyiwp+s=;
	b=lR+XIjKc4gM1MUDt4uL8u5xDWc8Zk4Afw6Y9Q3WbmBkWnf6obKq6UFsrIih50K+dQXyc
	 DAR7ws1O9nCPqq5fl8ywS1MlElTHPM+kfGIEk89l/HpVOgIeEWfdKMUZgoyX6p3R4HiIX
	 10Kp2PnSMg0nKqTGIRKeqzTnFdl3aXCCGr6goW1u8iG9kVrGxkztk8GMrosQ4A3nNX432
	 6IaqGjVuKBKX2pOdcsbzBU7l2we4wIS64Fyzl8g1doiE2lMdsV9+ecz2HqzVgFW5MHPNi
	 VHBoAZ5CtZm/H39rCRZsSavQomtxv1ZKV+VfAxMpA6aWozvIIEPbiq3M69X2Fn/pLcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+BiUW7o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B07A606A682;
	Thu, 10 Dec 2026 18:59:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+BiUW7o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E94221F00A10;
	Thu, 10 Dec 2026 18:59:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929152;
	bh=MRbbof56z7XHx+SbgiLA5QZZWis66iqNnnSQLyiwp+s=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=U+BiUW7o7HhhpTtKlCzaO/ZXHLbJNC+GeiuiAovKkPN2pEmoVWyZVr+qcnA2FqCZQ
	 ys2L2T05WWKO/q8iF9I+HlBNOcxDO5CLjjvmzzzZadJLAyO+LR6SXNZLksXDcNwBoW
	 fThgN76IyT0AprCkQ50VvKF1rm37RdO2ozXbDsZFq/ESVagzs/HcV5/89tGWE5R9km
	 dJ/mOAzUKSBA/KqwykFVIF5bNVRkyW1yvNnsOzQgEPFwIPzBvMsa7Ma11Msxft5Qlm
	 Q0bC6uJxHmB1QxOtRB9voZumVFNk4pkXQpVxBSmmpX1+dY/1P4sRkPp9GUiLRhUNaQ
	 1CgpEsApkgeaw==
Subject: Re: [PATCH net-next v2 09/10] selftests/bpf: Test passing metadata to
 seg6local End.BPF hook
From: netdev-bot+sashiko@kernel.org
To: jakub@cloudflare.com
Cc: netdev@vger.kernel.org, ast@kernel.org, kuba@kernel.org, kuniyu@google.com,
 pabeni@redhat.com, sdf@fomichev.me, bpf@vger.kernel.org,
 kernel-team@cloudflare.com, daniel@iogearbox.net, john.fastabend@gmail.com,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, davem@davemloft.net, horms@kernel.org, hawk@kernel.org,
 willemdebruijn.kernel@gmail.com, edumazet@kernel.org
Date: Thu, 10 Dec 2026 18:59:10 +0000
Message-ID: <179692915052.3148.638898733758921539@kernel.org>
In-Reply-To: <20261207-bpf-meta-gated-tracepoints-v2-9-2a3082d3420e@cloudflare.com>
References: <20261207-bpf-meta-gated-tracepoints-v2-9-2a3082d3420e@cloudflare.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In test_skb_trace__seg6local()
  (tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c),…
- [Low] In test_skb_trace__seg6local(), two error paths jump to
  cleanup_tc while the seg6_1 nstoken is still open: a failed…
- [Low] A new comment in test_skb_trace__seg6local() (line 1572) says
  "NS1: write skb_ext at TC egress on veth1, then send." The TC program…
- [Low] Three new multi-line comments in test_skb_trace__seg6local() put
  text on the same line as the opening '/*'.

--

selftests/bpf: Test passing metadata to seg6local End.BPF hook

This adds a tc_to_seg6local subtest to skb_trace_cross_hook. TC egress in
NS1 stashes metadata for the SRH-encapped packet. End.BPF in NS2 reads it
back through a new lwt_seg6local program, and NS3 decapsulates and
delivers the inner UDP packet.

> diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> index f722f91aaf20a..90811cbe763ff 100644
> --- a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> +++ b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> @@ -1456,6 +1456,193 @@ static void test_skb_trace__lwt(struct test_xdp_meta *skel, const char *name,

[ ... ]

> +	SYS(cleanup_put, "ip -n seg6_1 -6 route add fd01::/16 dev veth1 via fb00::21");
> +
> +	/* NS2: seg6local End.BPF for fd01::1, then forward to NS3.
> +	 * Use open_netns so the pinned prog on bpffs is accessible.
> +	 */

[Severity: Low]
This isn't a bug, but the BPF selftests style puts the opening /* of a
multi-line comment on its own line. The same goes for the "NS3: decap
point + UDP server." and "NS1: write skb_ext at TC egress" comments further
down. The block comment above test_skb_trace__seg6local() already uses the
preferred form.

> +	nstoken = open_netns("seg6_2");

[ ... ]

> +	/* NS1: write skb_ext at TC egress on veth1, then send.
> +	 * TC egress fires after seg6 encap, on the encapped packet.
> +	 */

[Severity: Low]
Is skb_ext the right name here? tc_meta_write goes through write_meta() in
progs/test_xdp_meta.c. That function stashes the metadata in meta_map,
keyed by the skb address, and then calls bpf_trace_skb():

	if (bpf_map_update_elem(map, &ctx, &meta_want, BPF_NOEXIST))
		return;
	if (bpf_trace_skb(ctx, 0))
		return;

There doesn't appear to be an skb extension involved.

> +	nstoken = open_netns("seg6_1");
> +	if (!ASSERT_OK_PTR(nstoken, "open seg6_1"))
> +		goto cleanup_server;
> +
> +	tc_hook.ifindex = if_nametoindex("veth1");
> +	if (!ASSERT_GT(tc_hook.ifindex, 0, "ifindex veth1"))
> +		goto cleanup_nstoken;
> +
> +	ret = bpf_tc_hook_create(&tc_hook);
> +	if (!ASSERT_OK(ret, "bpf_tc_hook_create"))
> +		goto cleanup_nstoken;
> +
> +	tc_opts.prog_fd = bpf_program__fd(skel->progs.tc_meta_write);
> +	ret = bpf_tc_attach(&tc_hook, &tc_opts);
> +	if (!ASSERT_OK(ret, "bpf_tc_attach"))
> +		goto cleanup_tc;
> +
> +	client_fd = socket(AF_INET6, SOCK_DGRAM, 0);
> +	if (!ASSERT_GE(client_fd, 0, "socket"))
> +		goto cleanup_tc;

[Severity: Low]
Do these two gotos leak the seg6_1 nstoken? In the unwind sequence,
cleanup_tc comes after cleanup_nstoken. So when bpf_tc_attach() or
socket() fails, close_netns(nstoken) is skipped.

The struct nstoken and its saved netns fd leak. The thread also returns
from the subtest still inside seg6_1, even though "ip netns del seg6_1"
has run. Any later subtests of test_skb_trace_cross_hook would start from
that netns.

Would goto cleanup_nstoken work for both? client_fd is still -1 at that
point, so cleanup_client does nothing.

> +
> +	dst.sin6_family = AF_INET6;
> +	dst.sin6_port = htons(1234);
> +	inet_pton(AF_INET6, "fb01::2", &dst.sin6_addr);
> +
> +	bytes = sendto(client_fd, test_payload, TEST_PAYLOAD_LEN, 0,
> +		       (void *)&dst, sizeof(dst));
> +
> +	close_netns(nstoken);
> +	nstoken = NULL;

[ ... ]

> +cleanup_nstoken:
> +	close_netns(nstoken);
> +cleanup_client:
> +	if (client_fd >= 0)
> +		close(client_fd);
> +cleanup_tc:
> +	bpf_tc_hook_destroy(&tc_hook);

[Severity: Medium]
Which netns does bpf_tc_hook_destroy() run in here? tc_hook.ifindex was
read with if_nametoindex("veth1") inside seg6_1, but by this point the
thread has usually left seg6_1. On the success path, close_netns() runs
right after sendto(), and cleanup_nstoken then restores the original
netns. The same happens on the bpf_tc_hook_create() failure path, the
sendto() failure path and the second open_netns("seg6_3") failure path.

On those paths the destroy runs in the test_progs netns, but with an
ifindex that belongs to seg6_1. For BPF_TC_EGRESS the call chain is:

bpf_tc_hook_destroy()
  __bpf_tc_detach(hook, NULL, true)

That sends RTM_DELTFILTER in the caller's current netns. Only tcm_ifindex
and the clsact egress parent are set, so it flushes every egress filter on
that device.

Ifindexes are allocated per netns, so veth1 probably gets a small index
such as 2. In the host netns that is often the primary NIC. Can this
delete clsact egress filters that another user or tool installed on that
host device?

The hook on seg6_1's veth1 itself is only removed when "ip netns del
seg6_1" runs. test_skb_trace__lwt() avoids this problem by staying in its
netns_new() namespace until bpf_tc_hook_destroy() has run.

> +cleanup_server:
> +	close(server_fd);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-bpf-meta-gated-tracepoints-v2-0-2a3082d3420e%40cloudflare.com
