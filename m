Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428670;
	b=szZdNG3gEFxcZh86u5/cvIm+KrJSmoeEkfN2gWgb+YWyLBHlkeT12Q7iVvBGxTqA+tU7
	 ccLq18qz3cwIA7HCpouzBK4mu6tWEnX4fUwgSMwkgkZffkj1FOBeWZq54wt4SpB/0MJoB
	 OsJp9LMtMSenwWtEko2Cijzod+LI4WbxvxPp/6pdK5qGPwocHEb7grxER5/+mt5dWbIFx
	 d478cNwVlpcVwHgLi3wjbY16+IHCspRJtaUyUO5pwIE5uNrss/mFKsMI2SA5Fsp8/EpGD
	 5cReQOKcbpEdAKsJm7aL2VzpyV79jbJAuw1frE4/dd3CnE4UDIaFUiRdcaj0s824lWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428670;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DrrkkD+ftMJvuiWlkJ5QcCGAc84KXoj136YLsfSEsOg=;
	b=kduGdmZY8IQGCInBJtqKIakaAVUh3KMBhFebUIv0iBLMShuoSGnF2YmFHgtVfRNf3ZjJ
	 sK0ujyymkKMC7zpP2hX+8KpMeA198Jw8p98Mr7Qgeew202BJjXiUfPOEU8rqWLLLpkGzy
	 NODzYbLB8SRmXLtYmrSl1HMe4MdJ2G/AGAYrV7fFlX4MuEEJfZFx86oPqMi8OgfUONDay
	 cu2aXbfdD0SwNSMqudaKr5l9BEcc+aM8fwL6Tyvx91tXBu9e5/m4P9QtvsQ0yEMD4yuAT
	 JYhEXvdao3n4YDFAaeFFoAgySwSM2c3SK+t2mi4NdL3chEkBBJf9pn5qNmGW6qgSgRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obLOcGvL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED44606A320;
	Wed, 16 Dec 2026 13:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obLOcGvL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF6331F00936;
	Wed, 16 Dec 2026 13:44:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797428670;
	bh=DrrkkD+ftMJvuiWlkJ5QcCGAc84KXoj136YLsfSEsOg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=obLOcGvLfiUMbtfTDh95Ey6nL4920JsfYeIlwiHlJXLl1OQg2Q9UXHG1gSEIsGJ58
	 3Q0UQ5qQ42flNclXektqyJtXVw70J0TnXa4thnf8r3JahGhDd5b/ODTh9BoP4j6pM9
	 YXEeJ4/01mnvjpxlyeMsBahGh8E/HRmU1meyRGsQUZSFo0ugslzK3h9K7PWmFgaBoC
	 +/+K+xsap9eq6TpFcCMfAy+s8hmK3XG93r63lecloc0WnhDGRtF1rzaQcgN7HaIPwi
	 UWhfIKcItAm4cCoOMPT3JuoOzj6EXTNHWQAytGw+4t0HNnv6swRr2843IZpKYxUr9u
	 mkKNKTDmYaEBw==
Subject: Re: [PATCH net v10 5/6] selftests/bpf: add xdp_shrink_frags
From: netdev-bot+sashiko@kernel.org
To: sst@poczta.fm
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, bpf@vger.kernel.org,
 netdev@vger.kernel.org, jiayuan.chen@linux.dev, phx0fer@gmail.com,
 maciej.fijalkowski@intel.com, tianyi@cloudflare.com, mfleming@cloudflare.com,
 tavip@google.com, toke@redhat.com, aleksander.lobakin@intel.com,
 lorenzo@kernel.org, lorenzo.bianconi@oss.qualcomm.com,
 ihor.solodrai@linux.dev, andrew+netdev@lunn.ch, willemb@google.com,
 horms@kernel.org, andrii@kernel.org, martin.lau@linux.dev, eddyz87@gmail.com,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org, memxor@gmail.com,
 emil@etsalapatis.com, shuah@kernel.org, linux-kselftest@vger.kernel.org
Date: Wed, 16 Dec 2026 13:44:27 +0000
Message-ID: <179742866732.3136.13765591482947404254@kernel.org>
In-Reply-To: <20261215125616.908046-6-sst@poczta.fm>
References: <20261215125616.908046-6-sst@poczta.fm>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In tools/testing/selftests/bpf/prog_tests/xdp_shrink_frags.c,
  run_subtest() treats TAINT_BAD_PAGE (bit 5 of…
- [Medium] test_veth_tx in
  tools/testing/selftests/bpf/prog_tests/xdp_shrink_frags.c is described…
- [Low] The commit message says that without the generic XDP and veth
  fixes, test_tun and test_veth both set TAINT_BAD_PAGE, "which fails…
- [Low] wait_for_prog() in
  tools/testing/selftests/bpf/prog_tests/xdp_shrink_frags.c stops…
- [Low] selftests/bpf: unconditional 6s ping stall in
  serial_test_xdp_shrink_frags()

--

selftests/bpf: add xdp_shrink_frags

This adds a BPF selftest. It attaches an xdp.frags program that shrinks a
whole frag away, so bpf_xdp_shrink_data() frees a page_pool frag on the
generic XDP (tun) and veth paths. A third subtest bounces the copied buff
with XDP_TX to cover the buff -> frame -> buff path, and kernel-side
failures are detected through TAINT_BAD_PAGE in /proc/sys/kernel/tainted.

> diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_shrink_frags.c b/tools/testing/selftests/bpf/prog_tests/xdp_shrink_frags.c
> new file mode 100644
> index 0000000000000..252465bd9b465
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/xdp_shrink_frags.c
> @@ -0,0 +1,330 @@

[ ... ]

> +static void wait_for_prog(struct xdp_shrink_frags *skel)
> +{
> +	int i;
> +
> +	for (i = 0; i < WAIT_ITERS && !skel->bss->shrink_ran; i++)
> +		usleep(WAIT_US);
> +}

[Severity: Low]
Can this return before frags_shrunk is visible?

The loop stops as soon as shrink_ran is non-zero. test_veth() and
test_veth_tx() then assert on frags_shrunk, which xdp_shrink() updates in a
separate atomic add:

progs/xdp_shrink_frags.c:xdp_shrink() {
    ...
	__sync_fetch_and_add(&shrink_ran, 1);
	if (had_frags)
		__sync_fetch_and_add(&frags_shrunk, 1);
    ...
}

On veth the program runs asynchronously in NAPI/softirq context, not in
the ping process. If that processing is delayed past ping's exit, the test
thread could see shrink_ran == 1 and still read frags_shrunk == 0. That
would give a spurious "frags_shrunk" failure.

The window is small. Would polling on frags_shrunk, the counter that is
actually asserted, close it?

test_tun() is not affected, because the IFF_NAPI_FRAGS writev() path runs
XDP synchronously.

[ ... ]

> +static void run_subtest(void (*fn)(struct xdp_shrink_frags *skel),
> +			struct xdp_shrink_frags *skel)
> +{
> +	bool tainted = bad_page_tainted();
> +
> +	skel->bss->shrink_ran = 0;
> +	skel->bss->frags_shrunk = 0;
> +
> +	fn(skel);
> +
> +	if (tainted)
> +		printf("cannot check TAINT_BAD_PAGE, it was set already\n");

[Severity: Low]
Should this path call test__skip() instead of letting the subtest report
PASS?

serial_test_xdp_shrink_frags() runs tun, then veth, then veth_tx:

	if (test__start_subtest("tun"))
		run_subtest(test_tun, skel);
	if (test__start_subtest("veth"))
		run_subtest(test_veth, skel);

On a kernel missing both fixes (with page checks on), test_tun() sets the
sticky TAINT_BAD_PAGE bit first. When the veth subtest starts, tainted is
already true, so the assert is skipped. frags_shrunk > 0 also holds on an
unfixed kernel, so veth reports PASS.

That doesn't match the commit message:

  "test_tun and test_veth make bad_page() report "Bad page state ...
  page_pool leak" and set TAINT_BAD_PAGE, which fails them."

Every subtest also reports PASS this way, rather than SKIP, on a machine
that was tainted before the test started.

> +	else
> +		ASSERT_FALSE(bad_page_tainted(), "TAINT_BAD_PAGE");

[Severity: Medium]
Does this check fire on a kernel that has page sanity checks disabled?

TAINT_BAD_PAGE is set by bad_page(). free_pages_prepare() only reaches it
when the check_pages_enabled static key is on:

mm/page_alloc.c:free_pages_prepare() {
    ...
	if (is_check_pages_enabled()) {
		if (free_page_is_bad(page))
			bad++;
    ...
}

That key is on by default only with CONFIG_DEBUG_VM. Without it,
mem_debugging_and_hardening_init() turns the key on only when check_pages=,
page poisoning, init_on_alloc/init_on_free or debug_pagealloc is active:

mm/mm_init.c:mem_debugging_and_hardening_init() {
    ...
	if (!IS_ENABLED(CONFIG_DEBUG_VM) && want_check_pages)
		static_branch_enable(&check_pages_enabled);
    ...
}

The BPF selftest configs (config, config.vm, config.x86_64) set none of
CONFIG_DEBUG_VM, INIT_ON_*_DEFAULT_ON or PAGE_POISONING. config.aarch64
and config.s390x set CONFIG_DEBUG_PAGEALLOC=y, but that still needs
debug_pagealloc=on at boot.

On such a kernel, the page_pool frag freed by page_frag_free() goes back
to the buddy allocator without any check. The taint bit is never set, and
the tun and veth subtests pass on an unfixed kernel as well. Unlike the
already-tainted case, nothing is printed to say the check could not run.

The commit message claim that the unfixed kernel "set TAINT_BAD_PAGE,
which fails them" seems to depend on the kernel config. Could the test
detect that page checks are off and skip? Or could the selftest config
enable an option that turns them on?

> +}

[ ... ]

> +/*
> + * LOCAL copies the incoming skb and returns XDP_TX, so the buff is turned
> + * into an xdp_frame and bounced to PEER, which shrinks a frag of the frame.
> + * veth takes plain page references for the frame, so the page_pool mem type
> + * the buff ran with must not reach it, or PEER returns a plain page to a
> + * page_pool. Kernels from before the page_pool mem type on veth pass this
> + * too: their frames are MEM_TYPE_PAGE_SHARED already.
> + */
> +static void test_veth_tx(struct xdp_shrink_frags *skel)
> +{

[ ... ]

> +	SYS_NOFAIL("ip netns exec %s ping -q -s 5000 -c 3 -W 1 %s",
> +		   ns1, VETH_LOCAL_IP);
> +
> +	wait_for_prog(skel);
> +	/* the shrink has to free a frag, or the subtest tests nothing */
> +	ASSERT_GT(skel->bss->frags_shrunk, 0, "frags_shrunk");

[Severity: Low]
Does this ping need to send three probes at the default one second
interval?

No echo reply can come back in either veth subtest. In test_veth(),
xdp_shrink() cuts 3000 bytes off the 5028-byte echo request but leaves
iph->tot_len alone, so ip_rcv_core() drops the request as truncated.
In test_veth_tx(), xdp_tx() on LOCAL bounces every request back to
PEER before the ns0 stack sees it.

Each ping therefore runs its full length: three probes one second
apart, plus the -W 1 wait after the last one. That is about 3 seconds
per subtest, and about 6 seconds for the test on every passing run.

serial_test_xdp_shrink_frags() is a serial test. test_progs runs it in
the sequential loop in main() after the parallel workers are done, so
this idle time adds directly to the wall-clock time of the whole
suite.

The XDP program only has to see one large packet to shrink a frag.
Would any of these be enough, while still going through
skb_pp_cow_data()?

- a single probe (-c 1)
- one 5000-byte UDP datagram sent with sendto() from ns1

If -c 3 is there to guard against the first request being lost, a
short -i interval would keep that and remove most of the stall.

[Severity: Medium]
Would this subtest catch the regression it is described as guarding
against?

The commit message says "it checks that the page_pool mem type of the
buff does not reach the frame". That would make it a guard for the reset
in veth_xdp_get():

drivers/net/veth.c:veth_xdp_get() {
    ...
	xdp->rxq->mem.type = MEM_TYPE_PAGE_SHARED;
    ...
}

Apart from the TAINT_BAD_PAGE check in run_subtest(), frags_shrunk > 0 is
the only assertion here, and it holds whether or not that store is there.

If the store regressed, the path would be roughly:

xdp_convert_buff_to_frame()     frame->mem_type = MEM_TYPE_PAGE_POOL
veth_xdp_rcv_one() on PEER      rxq->mem.type = frame->mem_type
xdp_shrink() -> bpf_xdp_shrink_data()
  __xdp_return(MEM_TYPE_PAGE_POOL)
    page_pool_put_full_netmem()

This drops a pp_ref_count reference that the frame never owned, because
LOCAL's consume_skb() already released the skb's pp reference. The plain
page reference that netmem_inc_ref() took in veth_xdp_get() is never
dropped. The page refcount never reaches zero, so bad_page() is not hit
and TAINT_BAD_PAGE stays clear.

Depending on the pool frag state, the likely symptoms are:

- the WARN_ON(ret < 0) in page_pool_unref_netmem(), which sets TAINT_WARN
  (bit 9), a bit bad_page_tainted() does not check
- a leaked page
- a NULL pool dereference

Only the last one makes the run fail. In most cases, then, wouldn't
test_veth_tx still pass on a kernel with this regression?

> +out:
> +	veth_cleanup(ns0, ns1);
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215125616.908046-1-sst%40poczta.fm
