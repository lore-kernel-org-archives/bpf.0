Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929145;
	b=S/yJyYgxl9F+UvPpPLaCq4xFoE+zti/Q/jRyBqAbR/9cJO1eOI2RuwRADB+EoRWmw2rm
	 4NfZEyC8Ag+4CAwl6Af1f+c9d3yWX2fam5DtxQW7YKe9q0FBRLl5RmbJk9NcZqqx6gG6c
	 xJNipQpr+AJRFoWS4Yp7ZZFiT2198dJ6D35WDHQknBBC3g4auRxj+ZtD4BnPfcuwZ0QwU
	 l+GRQGVWoI5LWL+1emV7gE0FQ3ZopFY7NzE6Wg90YcUx5unde8bqQYXI7J+Qz5p2ZdnCG
	 vh1XwadFjuepZptPjQ0XjbasopixowgmDy2OJi3MtTNTplVbpBJeF+d1eGKMm8K1isA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929145;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=97ZSsVapw+Xi4iM4XJX4x2KcIsAD260cabDLLvKWIV0=;
	b=C2/7dEARjMkxt6zsn0EUaCFrMxVa8e94vivsTLtvkSfAzoOTN58rYZa5En3pIKTZHbk6
	 ow8mKuUvOEXD1hqvFfBy5Xihi3IE4UK4/GWsRUmb08+gJamv58SOkZzGvgvpH6sWKY6zL
	 hOSNp4uDmQf9ILwtWnu9F+TTMBZQ2RZO2exKFekhp4jEn2z3zI1Z3TmG5aalIMuT47t4u
	 vRdx5alfCBCy23h7ttlID7ylgA4Jq9+F/YW4UAHLdG2STwyvVL7/1dhHj6JOG3QD4uYeU
	 cLIqJzWe4z4wDOOAoKIEuPz/3kUHnLgcGPHOmsSIAYu9srAKM8aJGi0+CWZqHGWbH1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F3a95YtE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EFD6606A33C;
	Thu, 10 Dec 2026 18:59:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F3a95YtE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F2941F00A04;
	Thu, 10 Dec 2026 18:59:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929144;
	bh=97ZSsVapw+Xi4iM4XJX4x2KcIsAD260cabDLLvKWIV0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=F3a95YtED5wvDy3lKi514AHZ9ZLRxnhe+UWHpsl/9xdZTzd48CHeaP1GkIY1mQBWh
	 Z0F04OMAhnuIJn7YJCG/0IMANNt/HoUjbOLzY+5fcDtlTKYYxFhqJCQW06NQycGz3J
	 ofy9bTRamRKxIqkS82fcWaa0bbVqC8rD42Ti8kVVbVQZ46EcVKYmqvsmITzZdu2QgH
	 E0sM2Oe02sqyYb66Kf6egeoiHfP09Y/Qw4MfRwjvou8Qn+CxNvpIVD20niXBW8Ob7K
	 /16T8whYe12QLQ3nEk2fQG1Kh8kqUZPgc/hvVAIkdMVntDVaqjZtkHcIp6zDFlr5Xg
	 QC4azncI1MoMA==
Subject: Re: [PATCH net-next v2 04/10] selftests/bpf: Test metadata passing to
 cgroup_skb and sk_filter hooks
From: netdev-bot+sashiko@kernel.org
To: jakub@cloudflare.com
Cc: netdev@vger.kernel.org, ast@kernel.org, kuba@kernel.org, kuniyu@google.com,
 pabeni@redhat.com, sdf@fomichev.me, bpf@vger.kernel.org,
 kernel-team@cloudflare.com, daniel@iogearbox.net, john.fastabend@gmail.com,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, davem@davemloft.net, horms@kernel.org, hawk@kernel.org,
 willemdebruijn.kernel@gmail.com, edumazet@kernel.org
Date: Thu, 10 Dec 2026 18:59:02 +0000
Message-ID: <179692914286.3148.6653967349055111526@kernel.org>
In-Reply-To: <20261207-bpf-meta-gated-tracepoints-v2-4-2a3082d3420e@cloudflare.com>
References: <20261207-bpf-meta-gated-tracepoints-v2-4-2a3082d3420e@cloudflare.com>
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

- [Medium] test_skb_trace__udp() expects the tagged UDP skb to be
  released, and its meta_map entry reaped by the skb_release tp_btf…
- [Medium] selftests/bpf: 32-bit stack overflow with void * key in
  meta_map helpers
- [Low] The two new BPF reader programs carry comments saying they read
  an skb extension: "/* Read skb_ext from cgroup/skb ingress -- tests…
- [Low] send_loopback_udp()…
- [Low] selftests/bpf: leaked meta_map entry on bpf_trace_skb() error in
  write_meta()

--

selftests/bpf: Test metadata passing to cgroup_skb and sk_filter hooks

This commit adds UDP reader subtests to the cross-hook metadata coverage.
A TC ingress program on loopback tags the skb and a UDP datagram is sent
over loopback. The stashed metadata is then read back from a
cgroup_skb/ingress program and from an SO_ATTACH_BPF socket filter.

> diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> index c32b6e89d6360..aa1935af10455 100644
> --- a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> +++ b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> @@ -956,3 +956,143 @@ void test_skb_trace_basic(void)
>  
>  	test_xdp_meta__destroy(skel);
>  }
> +
> +/* Send test_payload over loopback UDP to recv_fd */
> +static int send_loopback_udp(int recv_fd)
> +{

[ ... ]

> +	addr.sin_port = port;
> +	sendto(fd, test_payload, TEST_PAYLOAD_LEN, 0,
> +	       (void *)&addr, sizeof(addr));
> +	recvfrom(recv_fd, buf, sizeof(buf), 0, NULL, NULL);
> +	ret = 0;

[Severity: Low]
Should send_loopback_udp() check the return values of sendto() and
recvfrom() here?

The helper returns 0 even when the send fails or the datagram is dropped
before it reaches the socket. In that case recvfrom() waits out the 3
second SO_RCVTIMEO that start_server(..., 0) sets through settimeo(), and
then fails with EAGAIN.

test_skb_trace__udp() then polls for one more second. It fails only on
the indirect "test_pass" assertion, so the actual delivery failure is
hidden.

Other subtests later in the series already check these calls:

    ASSERT_EQ(ret, TEST_PAYLOAD_LEN, "sendto")
    ASSERT_EQ(ret, TEST_PAYLOAD_LEN, "recvfrom")

The later netfilter subtest also reuses this helper unchanged.

> +out:
> +	if (fd >= 0)
> +		close(fd);
> +	return ret;
> +}

[ ... ]

> +/* Test metadata passing across TC ingress -> UDP reader hook */
> +static void test_skb_trace__udp(struct test_xdp_meta *skel, const char *name,
> +				enum udp_reader_type reader)
> +{

[ ... ]

> +	if (send_loopback_udp(server_fd))
> +		goto cleanup_reader;
> +
> +	/* Poll every 10 msec up to 1 sec */
> +	for (i = 0; i < 100 && !skel->bss->test_pass; i++)
> +		usleep(10000);
> +	ASSERT_TRUE(skel->bss->test_pass, "test_pass");
> +
> +	/* Wait for all tracked skbs to be freed */
> +	for (i = 0; i < 100 && skel->bss->tracked_count > 0; i++)
> +		usleep(10000);
> +	ASSERT_EQ(skel->bss->tracked_count, 0, "tracked_count");
> +	ASSERT_TRUE(is_map_empty(skel->maps.meta_map), "stash drained");

[Severity: Medium]
Can this drain check fail intermittently because the received skb goes
through the deferred free path?

recvfrom() ends up in:

udp_recvmsg()
  skb_consume_udp()
    skb_attempt_defer_free()

net/ipv4/udp.c:skb_consume_udp() {
    ...
	if (!skb_shared(skb)) {
		skb_orphan(skb);
		skb_attempt_defer_free(skb);
		return;
	}
    ...
}

skb_attempt_defer_free() frees synchronously only in three cases:
skb->alloc_cpu is the current CPU, the alloc CPU is offline, or the defer
list is over capacity. In every other case the skb is queued on the alloc
CPU's defer list. The kick only happens here:

	kick = (defer_count - 1) == (defer_max >> 1) || defer_count == defer_max;

A single skb never meets that condition. The list is then drained only
when the alloc CPU next runs skb_defer_free_flush() (net_rx_action, busy
poll or threaded napi), or on CPU hotplug.

sendto() sets alloc_cpu. Suppose the test thread moves to another CPU
before recvfrom(). Then the skb_release tracepoint in
skb_release_head_state() does not fire until some unrelated NET_RX
activity happens on the original CPU.

tracked_count stays at 1, and both the "tracked_count" and "stash
drained" assertions fail even though the kernel behaves correctly. The
thread can move because of preemption, load balancing, or a blocking
recvfrom() that wakes on another CPU. This is more likely under parallel
test_progs runs.

Cleanup then destroys tp_link while the skb is still pending. Its
meta_map entry is never reaped and stays until the next subtest calls
reset_skb_trace_test_state().

The earlier tuntap/veth/gre subtests end with TC_ACT_SHOT, which frees
synchronously. So these UDP subtests look like the first ones whose drain
check depends on the deferred free after socket consume.

Also, a plain recvfrom() of an unshared skb never reaches
__consume_stateless_skb(), which is the UDP-specific trace_skb_release()
site added by the series.

The later netfilter subtest reuses the same send_loopback_udp() pattern
unchanged. Nothing later in the series pins the CPU or otherwise avoids
this.

> +
> +cleanup_reader:
> +	bpf_link__destroy(reader_link);

[ ... ]

> diff --git a/tools/testing/selftests/bpf/progs/test_xdp_meta.c b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
> index 2c841c7bd9790..cb0fb53d9a308 100644
> --- a/tools/testing/selftests/bpf/progs/test_xdp_meta.c
> +++ b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
> @@ -747,4 +747,37 @@ int BPF_PROG(skb_free, struct sk_buff *skb, void *location)
>  	return 0;
>  }
>  
> +/* Read skb_ext from cgroup/skb ingress -- tests cross-hook survival */
> +SEC("cgroup_skb/ingress")
> +int cgrp_meta_read(struct __sk_buff *ctx)
> +{
> +	__u8 *meta_have;
> +
> +	meta_have = bpf_map_lookup_elem(&meta_map, &ctx);

[ ... ]

> +/* Read skb_ext from socket filter -- tests TC -> sk_filter path */
> +SEC("socket")
> +int sk_filter_meta_read(struct __sk_buff *ctx)

[Severity: Low]
This isn't a bug, but are the skb_ext references in these comments
accurate?

Neither cgrp_meta_read() nor sk_filter_meta_read() touches an skb
extension. Both only call bpf_map_lookup_elem(&meta_map, &ctx), and
meta_map is a hash map keyed by the struct __sk_buff pointer. The
tc_meta_write() comment says the same thing: "Stash test metadata in the
meta_map, keyed by the skb address".

The kernel side does not use skb_ext either:

  - bpf_trace_skb() only sets skb->traced.
  - Its kernel-doc describes "per-packet metadata kept in a BPF map keyed
    by the skb address".
  - enum skb_ext_id has no BPF entry.

The cgroup name "/skb_ext_udp" in test_skb_trace__udp() uses the same
naming. The wording is still present at the end of the series and shows
up in other patches of it too. It looks left over from an earlier
skb_ext-based design.

Could these comments and the cgroup name be reworded? As written, a
reader could think the test covers skb_ext clone/copy propagation.

> +{
> +	__u8 *meta_have;
> +
> +	meta_have = bpf_map_lookup_elem(&meta_map, &ctx);

[ ... ]

> @@ -956,3 +956,143 @@ void test_skb_trace_basic(void)
>  
>  	test_xdp_meta__destroy(skel);
>  }
> +
> +/* Send test_payload over loopback UDP to recv_fd */
> +static int send_loopback_udp(int recv_fd)
> +{
> +	struct sockaddr_in addr = {
> +		.sin_family = AF_INET,
> +		.sin_addr.s_addr = htonl(INADDR_LOOPBACK),
> +	};
> +	char buf[TEST_PAYLOAD_LEN];
> +	int ret = -1;
> +	int fd = -1;
> +	int port;
> +
> +	port = get_socket_local_port(recv_fd);
> +	if (!ASSERT_GE(port, 0, "get_port"))
> +		goto out;
> +
> +	fd = socket(AF_INET, SOCK_DGRAM, 0);
> +	if (!ASSERT_GE(fd, 0, "socket"))
> +		goto out;
> +
> +	addr.sin_port = port;
> +	sendto(fd, test_payload, TEST_PAYLOAD_LEN, 0,
> +	       (void *)&addr, sizeof(addr));
> +	recvfrom(recv_fd, buf, sizeof(buf), 0, NULL, NULL);
> +	ret = 0;
> +out:
> +	if (fd >= 0)
> +		close(fd);
> +	return ret;
> +}
> +
> +enum udp_reader_type {
> +	READER_CGRP_SKB,
> +	READER_SK_FILTER,
> +};
> +
> +/* Test metadata passing across TC ingress -> UDP reader hook */
> +static void test_skb_trace__udp(struct test_xdp_meta *skel, const char *name,
> +				enum udp_reader_type reader)
> +{
> +	LIBBPF_OPTS(bpf_tc_hook, tc_hook,
> +		    .ifindex = 1 /* IFINDEX_LO */,
> +		    .attach_point = BPF_TC_INGRESS);
> +	LIBBPF_OPTS(bpf_tc_opts, tc_opts, .handle = 1, .priority = 1);
> +	struct bpf_link *reader_link = NULL;
> +	struct bpf_link *tp_link = NULL;
> +	struct netns_obj *ns = NULL;
> +	int server_fd;
> +	int cgroup_fd;
> +	int filter_fd;
> +	int ret;
> +	int i;
> +
> +	reset_skb_trace_test_state(skel);
> +
> +	ns = netns_new(name, true);
> +	if (!ASSERT_OK_PTR(ns, "netns_new"))
> +		return;
> +
> +	tp_link = bpf_program__attach(skel->progs.skb_free);
> +	if (!ASSERT_OK_PTR(tp_link, "tp_attach"))
> +		goto cleanup_netns;
> +
> +	cgroup_fd = test__join_cgroup("/skb_ext_udp");
> +	if (!ASSERT_GE(cgroup_fd, 0, "join_cgroup"))
> +		goto cleanup_tp;
> +
> +	server_fd = start_server(AF_INET, SOCK_DGRAM, "127.0.0.1", 0, 0);
> +	if (!ASSERT_GE(server_fd, 0, "start_server"))
> +		goto cleanup_cgroup;
> +
> +	ret = bpf_tc_hook_create(&tc_hook);
> +	if (!ASSERT_OK(ret, "bpf_tc_hook_create"))
> +		goto cleanup_server;
> +
> +	tc_opts.prog_fd = bpf_program__fd(skel->progs.tc_meta_write);

[Severity: Low]
Can write_meta() leave an orphaned entry in meta_map here?

tc_meta_write() calls write_meta(ctx, &meta_map). That first inserts
the skb pointer with bpf_map_update_elem(map, &ctx, &meta_want,
BPF_NOEXIST) and then calls bpf_trace_skb(ctx, 0).

bpf_trace_skb() can fail, for example with -EBUSY when skb_shared(skb)
is true. write_meta() then returns without removing the entry it just
inserted.

skb->traced was never set, so the gated skb_release tracepoint never
runs skb_free() for that skb, and nothing deletes the entry. The "stash
drained" assertion in test_skb_trace__udp() then fails. A later skb
allocated at the same address also cannot be stashed, because of
BPF_NOEXIST. The entry stays until the next
reset_skb_trace_test_state() call drains it from userspace.

Should write_meta() call bpf_map_delete_elem(map, &ctx) on the
bpf_trace_skb() error path?

> +	ret = bpf_tc_attach(&tc_hook, &tc_opts);
> +	if (!ASSERT_OK(ret, "bpf_tc_attach"))
> +		goto cleanup_tc;
> +
> +	switch (reader) {
> +	case READER_CGRP_SKB:
> +		reader_link = bpf_program__attach_cgroup(skel->progs.cgrp_meta_read,
> +							 cgroup_fd);
> +		if (!ASSERT_OK_PTR(reader_link, "attach_cgroup"))
> +			goto cleanup_tc;
> +		break;
> +	case READER_SK_FILTER:
> +		filter_fd = bpf_program__fd(skel->progs.sk_filter_meta_read);
> +		ret = setsockopt(server_fd, SOL_SOCKET, SO_ATTACH_BPF,
> +				 &filter_fd, sizeof(filter_fd));
> +		if (!ASSERT_OK(ret, "attach_socket_filter"))
> +			goto cleanup_tc;
> +		break;
> +	}
> +
> +	if (send_loopback_udp(server_fd))
> +		goto cleanup_reader;
> +
> +	/* Poll every 10 msec up to 1 sec */
> +	for (i = 0; i < 100 && !skel->bss->test_pass; i++)
> +		usleep(10000);
> +	ASSERT_TRUE(skel->bss->test_pass, "test_pass");
> +
> +	/* Wait for all tracked skbs to be freed */
> +	for (i = 0; i < 100 && skel->bss->tracked_count > 0; i++)
> +		usleep(10000);
> +	ASSERT_EQ(skel->bss->tracked_count, 0, "tracked_count");
> +	ASSERT_TRUE(is_map_empty(skel->maps.meta_map), "stash drained");
> +
> +cleanup_reader:
> +	bpf_link__destroy(reader_link);
> +cleanup_tc:
> +	bpf_tc_hook_destroy(&tc_hook);
> +cleanup_server:
> +	close(server_fd);
> +cleanup_cgroup:
> +	close(cgroup_fd);
> +cleanup_tp:
> +	bpf_link__destroy(tp_link);
> +cleanup_netns:
> +	netns_free(ns);
> +}
> +
> +void test_skb_trace_cross_hook(void)
> +{
> +	struct test_xdp_meta *skel = NULL;
> +
> +	skel = test_xdp_meta__open_and_load();
> +	if (!ASSERT_OK_PTR(skel, "open and load skeleton"))
> +		return;
> +
> +	if (test__start_subtest("tc_to_cgrp_ingress"))
> +		test_skb_trace__udp(skel, "tc_to_cgrp_ingress", READER_CGRP_SKB);
> +	if (test__start_subtest("tc_to_sk_filter"))
> +		test_skb_trace__udp(skel, "tc_to_sk_filter", READER_SK_FILTER);
> +
> +	test_xdp_meta__destroy(skel);
> +}

[Severity: Medium]
Is it safe to pass &key with key declared as void * in the meta_map
helpers?

meta_map in progs/test_xdp_meta.c declares
__type(key, struct __sk_buff *). The BPF object is built for a 64-bit
target, and libbpf sets an 8 byte pointer size on the object BTF. The
map is therefore created with key_size 8, whatever the userspace ABI.

is_map_empty() and reset_skb_trace_test_state() in
xdp_context_test_run.c both declare a local void *key and pass its
address to bpf_map_get_next_key(). reset_skb_trace_test_state() also
passes it to bpf_map_delete_elem(). The new test_skb_trace__udp() calls
both helpers.

On a 32-bit test_progs build sizeof(void *) is 4. Whenever meta_map
holds an entry, the kernel copies 8 bytes into a 4 byte stack slot.
bpf_map_delete_elem() then reads 4 bytes past it.

That corrupts the test_progs stack, or trips the stack protector, on
32-bit targets. It also happens in exactly the case the "stash drained"
check is meant to report, a non-empty meta_map, and when leftover
entries are reaped at the start of a subtest.

The helpers predate this patch, but this patch adds new callers. Would
declaring the key as __u64 in both helpers be enough?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-bpf-meta-gated-tracepoints-v2-0-2a3082d3420e%40cloudflare.com
