Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929146;
	b=fsmGNaPmZBe+gOFfaVN+jfyW1y4Lku+Q1JI5rZljeR50y3lgWMvOyDqqZexfrkmeqi7Z
	 o0x4JY3sj8QdKnIeX1eFcIiGzuwV+TBR8J4uhRXtoBeuxcVFgNQ606RgUcXO/tYHlUr4+
	 12bf/z4FHn5el4fIkUDxaHQrKB+ZNbi1rl65fYvKpOdxgTyUC+JbbtN/R5hqOIpHt9u1u
	 o1b3KTrEBn2zUFppKRNXdtqrYJ6fR/PlzTFnGBFLU/EzzzCWTLyTocgyvJhVS5qBqbyRe
	 C9zpKYRsMVSzTGVu1IOQKL2ZblNgS+KEIxYy9x0nPlplK8UpnSlDpZWoTNANwnoW8KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929146;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6eqCDHwVZQ5X3I9GDlIV4SS+XfyfSRiEL435i1SmP0o=;
	b=lVnNk4c3RAmd8tTocWeqh/2qGCH/K0H0mNueeAbvHGVo23B4Pmc+BXqkI7ZcjUOq/fTk
	 f23OiUf3GUVkC3RmJDJ9B2vsZDeQaJYAq4DMMnc8uPALYm7uXAEjzIIzMfHojCajIgAoF
	 LJ/HhCLn8vbF/xWlVTL0JTXEtmZhUpRTuSA0rx+6Moujh3qQAMYE8Qi/f54gaZ2wqEhWB
	 5UccxLYq5LNlQFIgflF7RZqUkF+UU3+2MfsQwQCDFIbTlZfQ8l16FVkZLRoviy1+FPIXi
	 a7PrjF8G0KM76Jvfl3nfjutDznLDd2Gc1fuWCUvUW/u6HqMU78JgXEXgZwA7EWxWxtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Z6PMg3/n";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9887C606A334;
	Thu, 10 Dec 2026 18:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6PMg3/n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42D071F00936;
	Thu, 10 Dec 2026 18:59:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929146;
	bh=6eqCDHwVZQ5X3I9GDlIV4SS+XfyfSRiEL435i1SmP0o=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Z6PMg3/n3Zxv6TiN+hctDAjj5rC+8fDRrlBQef7iLlRNoZzsn7PpQ8FIMtoqkWBEw
	 d7MBVqd87/7DBiKCwDilsmLIVB6RUCgKWdihLGKiO05UL5piTqw8IgBXxdiNrVM56m
	 DB9sGArXeNGPbFxfwRDJc8TiI2IKQTSJo5WhdJRdT7+bbBb/bPans97LNbDdjxlnOS
	 romt189paAlPvTl+Pt5WrShdWgDWNEieear6u0IxkUzncXNHbLQAf2GAXl8kUMgKV3
	 CTSu1TLZlKmEZAHXM0ltV/4fxsQI9RqUPH3glMLMetD2CzNTlSvPaWDpq6aCxhmQL3
	 qppJS39ZApziw==
Subject: Re: [PATCH net-next v2 05/10] selftests/bpf: Test passing metadata to
 sock_ops and LSM hooks
From: netdev-bot+sashiko@kernel.org
To: jakub@cloudflare.com
Cc: netdev@vger.kernel.org, ast@kernel.org, kuba@kernel.org, kuniyu@google.com,
 pabeni@redhat.com, sdf@fomichev.me, bpf@vger.kernel.org,
 kernel-team@cloudflare.com, daniel@iogearbox.net, john.fastabend@gmail.com,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, davem@davemloft.net, horms@kernel.org, hawk@kernel.org,
 willemdebruijn.kernel@gmail.com, edumazet@kernel.org
Date: Thu, 10 Dec 2026 18:59:04 +0000
Message-ID: <179692914485.3148.12319433590766488890@kernel.org>
In-Reply-To: <20261207-bpf-meta-gated-tracepoints-v2-5-2a3082d3420e@cloudflare.com>
References: <20261207-bpf-meta-gated-tracepoints-v2-5-2a3082d3420e@cloudflare.com>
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

- [Medium] selftests/bpf: stack overflow on 32-bit userspace from void *
  map key
- [Low] In this patch, test_skb_trace__tcp_ingress() in
  tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c adds…
- [Low] test_skb_trace__tcp_ingress() in
  tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c declares…
- [Low] The comment on tc_meta_write_port() in
  tools/testing/selftests/bpf/progs/test_xdp_meta.c says "Write metadata…

--

selftests/bpf: Test passing metadata to sock_ops and LSM hooks

This patch extends the metadata cross-hook tests to the TCP ingress path.
A TC ingress program on loopback tags the skb. The stashed metadata is
then read back from a sock_ops program at
BPF_SOCK_OPS_PASSIVE_ESTABLISHED_CB and from the LSM
inet_conn_established hook.

> diff --git a/tools/testing/selftests/bpf/prog_tests/socket_helpers.h b/tools/testing/selftests/bpf/prog_tests/socket_helpers.h
> index 4a570998612d3..1ed38628e4319 100644
> --- a/tools/testing/selftests/bpf/prog_tests/socket_helpers.h
> +++ b/tools/testing/selftests/bpf/prog_tests/socket_helpers.h
> @@ -3,6 +3,7 @@
>  #ifndef __SOCKET_HELPERS__
>  #define __SOCKET_HELPERS__
>  
> +#include <error.h>
>  #include <sys/un.h>
>  #include <linux/vm_sockets.h>
>  
> diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> index aa1935af10455..4d2ae0cb813cf 100644
> --- a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> +++ b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> @@ -3,6 +3,7 @@
>  #include <network_helpers.h>
>  #include <linux/ipv6.h>
>  #include <arpa/inet.h>
> +#include "socket_helpers.h"

[Severity: Low]
This isn't a bug, but is anything from socket_helpers.h used in this
patch?

test_skb_trace__tcp_ingress() only calls start_server(),
get_socket_local_port() and connect_to_fd(), which come from
network_helpers.h, plus accept(), close() and usleep() from libc.

The commit message also doesn't mention the <error.h> addition to the
shared socket_helpers.h header. That addition makes the header
self-contained for the FAIL_ERRNO / error_at_line() users.

Later in the series, the sk_skb stream verdict test uses create_pair(),
recv_timeout() and IO_TIMEOUT_SEC, so the final tree is fine. Would it be
cleaner to move both the include and the <error.h> hunk into that later
patch, where they are first needed?

>  #include "test_xdp_context_test_run.skel.h"
>  #include "test_xdp_meta.skel.h"
>  
> @@ -1081,6 +1082,114 @@ static void test_skb_trace__udp(struct test_xdp_meta *skel, const char *name,
>  	netns_free(ns);
>  }
>  
> +enum tcp_reader_type {
> +	READER_SKOPS,
> +	READER_LSM,
> +};
> +
> +/* Test metadata passing across TC ingress -> TCP reader hook */
> +static void test_skb_trace__tcp_ingress(struct test_xdp_meta *skel, const char *name,
> +					enum tcp_reader_type reader)
> +{
> +	LIBBPF_OPTS(bpf_tc_hook, tc_hook,
> +		    .ifindex = 1 /* IFINDEX_LO */,
> +		    .attach_point = BPF_TC_INGRESS);
> +	LIBBPF_OPTS(bpf_tc_opts, tc_opts, .handle = 1, .priority = 1);
> +	struct bpf_link *reader_link = NULL, *copy_link = NULL;

[ ... ]

> +	close(conn_fd);
> +cleanup_client:
> +	close(client_fd);
> +cleanup_reader:
> +	bpf_link__destroy(copy_link);

[Severity: Low]
Is copy_link a leftover from an earlier version of this test?

In test_skb_trace__tcp_ingress() it is initialized to NULL and never
assigned. That makes bpf_link__destroy(copy_link) a no-op on every run of
the tc_to_lsm and tc_to_skops subtests. It is still unused at the end of
the series. Could the variable and the destroy call be dropped?

> +	bpf_link__destroy(reader_link);
> +cleanup_tc:
> +	bpf_tc_hook_destroy(&tc_hook);

[ ... ]

> diff --git a/tools/testing/selftests/bpf/progs/test_xdp_meta.c b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
> index cb0fb53d9a308..dfaa181e1cb67 100644
> --- a/tools/testing/selftests/bpf/progs/test_xdp_meta.c
> +++ b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
> @@ -763,6 +763,74 @@ int cgrp_meta_read(struct __sk_buff *ctx)
>  	return 1;
>  }
>  
> +__be16 target_port;
> +
> +#define TCPV4_HDR_OFF	(sizeof(struct ethhdr) + sizeof(struct iphdr))
> +#define TCPV4_SPORT_OFF	(TCPV4_HDR_OFF + offsetof(struct tcphdr, source))
> +#define TCPV4_DPORT_OFF	(TCPV4_HDR_OFF + offsetof(struct tcphdr, dest))
> +
> +/* Write metadata on TCP packets to/from target_port */
> +SEC("tc")
> +int tc_meta_write_port(struct __sk_buff *ctx)
> +{
> +	__be16 sport, dport;
> +
> +	if (ctx->protocol != __bpf_constant_htons(ETH_P_IP))
> +		return TC_ACT_UNSPEC;
> +	if (bpf_skb_load_bytes(ctx, TCPV4_SPORT_OFF, &sport, sizeof(sport)))
> +		return TC_ACT_UNSPEC;

[Severity: Low]
The comment says this writes metadata on TCP packets, but does
tc_meta_write_port() actually filter on TCP?

The only check is ctx->protocol == ETH_P_IP. After that, two 16-bit
words are read at fixed offsets that assume a 20-byte IPv4 header.
Neither iph->protocol == IPPROTO_TCP nor iph->ihl == 5 is checked.

So any IPv4 packet with matching bytes at those offsets would go through
write_meta(), for example UDP to the same port number. A TCP packet with
IP options would be read at the wrong offsets.

In the current subtests each run gets its own fresh netns, so the only
loopback traffic is the test's own TCP connection. The later sk_skb
stream verdict test reuses this program unchanged.

Would it make sense to either add the IPPROTO_TCP / ihl checks, or
reword the comment so it matches what the program checks?

> +	if (bpf_skb_load_bytes(ctx, TCPV4_DPORT_OFF, &dport, sizeof(dport)))
> +		return TC_ACT_UNSPEC;
> +	if (sport != target_port && dport != target_port)
> +		return TC_ACT_UNSPEC;
> +
> +	write_meta(ctx, &meta_map);
> +
> +	return TC_ACT_UNSPEC;
> +}

[ ... ]

> @@ -1081,6 +1082,114 @@ static void test_skb_trace__udp(struct test_xdp_meta *skel, const char *name,
>  	netns_free(ns);
>  }
>  
> +enum tcp_reader_type {
> +	READER_SKOPS,
> +	READER_LSM,
> +};
> +
> +/* Test metadata passing across TC ingress -> TCP reader hook */
> +static void test_skb_trace__tcp_ingress(struct test_xdp_meta *skel, const char *name,
> +					enum tcp_reader_type reader)
> +{
> +	LIBBPF_OPTS(bpf_tc_hook, tc_hook,
> +		    .ifindex = 1 /* IFINDEX_LO */,
> +		    .attach_point = BPF_TC_INGRESS);
> +	LIBBPF_OPTS(bpf_tc_opts, tc_opts, .handle = 1, .priority = 1);
> +	struct bpf_link *reader_link = NULL, *copy_link = NULL;
> +	struct bpf_link *tp_link = NULL;
> +	struct netns_obj *ns = NULL;
> +	int server_fd;
> +	int cgroup_fd;
> +	int client_fd;
> +	int conn_fd;
> +	int port;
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
> +	cgroup_fd = test__join_cgroup("/skb_ext_tcp");
> +	if (!ASSERT_GE(cgroup_fd, 0, "join_cgroup"))
> +		goto cleanup_tp;
> +
> +	server_fd = start_server(AF_INET, SOCK_STREAM, "127.0.0.1", 0, 0);
> +	if (!ASSERT_GE(server_fd, 0, "start_server"))
> +		goto cleanup_cgroup;
> +
> +	port = get_socket_local_port(server_fd);
> +	if (!ASSERT_GE(port, 0, "get_port"))
> +		goto cleanup_server;
> +
> +	skel->bss->target_port = port;
> +
> +	ret = bpf_tc_hook_create(&tc_hook);
> +	if (!ASSERT_OK(ret, "bpf_tc_hook_create"))
> +		goto cleanup_server;
> +
> +	tc_opts.prog_fd = bpf_program__fd(skel->progs.tc_meta_write_port);
> +	ret = bpf_tc_attach(&tc_hook, &tc_opts);
> +	if (!ASSERT_OK(ret, "bpf_tc_attach"))
> +		goto cleanup_tc;
> +
> +	switch (reader) {
> +	case READER_SKOPS:
> +		reader_link = bpf_program__attach_cgroup(skel->progs.skops_meta_read,
> +							 cgroup_fd);
> +		if (!ASSERT_OK_PTR(reader_link, "attach_skops"))
> +			goto cleanup_reader;
> +		break;
> +	case READER_LSM:
> +		reader_link = bpf_program__attach_lsm(skel->progs.lsm_meta_read);
> +		if (!ASSERT_OK_PTR(reader_link, "attach_lsm"))
> +			goto cleanup_reader;
> +		break;
> +	}
> +
> +	client_fd = connect_to_fd(server_fd, 0);
> +	if (!ASSERT_GE(client_fd, 0, "connect"))
> +		goto cleanup_reader;
> +
> +	conn_fd = accept(server_fd, NULL, NULL);
> +	if (!ASSERT_GE(conn_fd, 0, "accept"))
> +		goto cleanup_client;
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
> +	close(conn_fd);
> +cleanup_client:
> +	close(client_fd);
> +cleanup_reader:
> +	bpf_link__destroy(copy_link);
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
>  void test_skb_trace_cross_hook(void)
>  {
>  	struct test_xdp_meta *skel = NULL;

[Severity: Medium]
This isn't new in this patch, but the new subtests also call
reset_skb_trace_test_state() and is_map_empty(). Does the key buffer
in those helpers match the size of the meta_map key?

On the BPF side, meta_map uses __type(key, struct __sk_buff *). BPF
pointers are always 8 bytes, so libbpf sizes the map with key_size = 8.
Both userspace helpers declare the key as void *key and pass &key to
bpf_map_get_next_key() and bpf_map_delete_elem().

On 32-bit userspace, sizeof(void *) is 4. map_get_next_key() in
kernel/bpf/syscall.c does copy_to_user() of map->key_size bytes, so it
writes 8 bytes into the 4-byte stack slot. bpf_map_delete_elem() then
reads 4 bytes past it.

That corrupts the test_progs stack, or trips the stack protector,
whenever meta_map is not empty when either helper runs. With these
subtests that can happen at the start of tc_to_skops. tc_to_lsm closes
conn_fd and client_fd while tc_meta_write_port is still attached, so
the teardown segments can be stashed in meta_map.

Would declaring the key as __u64 in both helpers be enough here, or
would you rather size the buffer from bpf_map__key_size()? Since the
helpers come from an earlier patch in the series, the fix probably
belongs there.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-bpf-meta-gated-tracepoints-v2-0-2a3082d3420e%40cloudflare.com
