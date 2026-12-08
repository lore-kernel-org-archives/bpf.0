Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734703;
	b=I3UPs1PSruguB4zGRvq28rpcsmKOrlAClftfL8HT3B4NPGsXOPV0gDv5xj8rTXodbiX9
	 SA4MTn8Mi1uj77VfWK829/3z2q/qqOjig+wNwlIElYW1EipDFG7ZbI3GKHLmGEoMoARhw
	 Fw8fsMD89YOlATi7y0rqlWchE/uL04pQR5FJqNpMpzqJ+l/G3Eous8bIuoGa3OHhMbotA
	 3waF3z2lMm4GJtpe1XKzHW9YJiAL4L/1uOWKN1B3QFKESH45qxl1eD/viXUPaOq0J+WO8
	 G3Ld72DSFCbrlXFsUpM7jKuLCGzWFOZA+EM23tjJhVmlHlDjISlAXiG6a++9OgXF24g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734703;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YybqOoaK+KAtJbvsXBdSgqkZtVqoRBr1RVi8xYN1EjA=;
	b=e10BY5G7uailo2eTaXzdSWKdNP//i3i/HFkQfXmYe+mbi+FWf4RtRvyM2YVGjbtRMKmw
	 p9OLfs7W62Ury3f2giWDsundW6QA81GyfGHSTKZQpj7Kq0CXFB+8fmfqaQp0HfEoG3sXt
	 ehP7pb2en3MSy2advAggkw3V2pm+bIherI0IQRpfRdi2L7dQqXrzTNWpWjRxAnOz+irxq
	 VZkQfK0oKuQ7Mk/jtKzohhYLldO4bhXALjKdnSCv6d9dRiwk36NtU9daIXgq+HevX2fYo
	 EewM7tEEd44thrg2YpxCj2a7xuasQCiA0S9JPSaBdFS013aaTQO66n2c3yf4DRQHv9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ACBmlj1C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 442BF606A333
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 12:58:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ACBmlj1C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E1271F00936;
	Tue,  8 Dec 2026 12:58:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734703;
	bh=YybqOoaK+KAtJbvsXBdSgqkZtVqoRBr1RVi8xYN1EjA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ACBmlj1CIZSChlE9jRBuBsZGYWQUvKGEyxLYGBAEuFG9SoJlM6y40OFK9ZhMpSTIs
	 3zY3o/A72UHGyMVYdR2EKh33XYT7zXbftiVMmJtE9AMU+Jl4br0d3OSUTm/KsnvSz7
	 w4SXMeFyIktNdDKg884F8hcOJ2cROleeVvw4ro+3WtRUyEO8gEOcNIxQDIl2VI9jBS
	 poeDnrU5w27aerjm/lLnbJaeQ8OS9fdv05PpnXwwX+EmVuQ5+A8gRq/28EAGrTvq+D
	 22OAyObfz0ME+5dvD4vqtdXP9V/vqkH1gSTfsV4ti9IOoP9PVrt7mMGFoPRFDD8Wle
	 J58llxKi67p7g==
Message-ID: <sashiko-outbox-256551@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 07/10] selftests/bpf: Test passing metadata
 to netfilter hook
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jakub Sitnicki" <jakub@cloudflare.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261207-bpf-meta-gated-tracepoints-v2-7-2a3082d3420e@cloudflare.com>
References: <20261207-bpf-meta-gated-tracepoints-v2-0-2a3082d3420e@cloudflare.com>
 <20261207-bpf-meta-gated-tracepoints-v2-7-2a3082d3420e@cloudflare.com>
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
Date: Tue, 08 Dec 2026 12:58:22 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] selftests/bpf: 32-bit stack overflow via void * key for
  8-byte meta_map
- [Medium] bpf: skb_consume_udp() deferred free delays
  trace_skb_release()
- [Low] selftests/bpf: test_skb_trace__nf() duplicates
  test_skb_trace__udp()
- [Low] selftests/bpf: write_meta() leaks meta_map entry on
  bpf_trace_skb() error
- [Low] selftests/bpf: send_loopback_udp() ignores sendto() and
  recvfrom() errors
--

commit fd1be9b7020602cdac6e0ec0cdc4ed8c5217382e
Author: Jakub Sitnicki <jakub@cloudflare.com>

selftests/bpf: Test passing metadata to netfilter hook

This commit adds a TC ingress to netfilter NF_INET_LOCAL_IN cross-hook
selftest for the skb metadata stash on loopback.

> diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.=
c b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> index 8669753cf5456..8ec4544586af8 100644
> --- a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> +++ b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c

[ ... ]

> @@ -1274,6 +1275,78 @@ static void test_cgrp_egress_to_kfree_skb(struct t=
est_xdp_meta *skel)
>  		close(cgroup_fd);
>  }
> =20
> +/* Test metadata passing across TC ingress -> netfilter hook */
> +static void test_skb_trace__nf(struct test_xdp_meta *skel, const char *n=
ame)
> +{

[Severity: Low]
Can test_skb_trace__udp() be reused here instead of duplicating the
harness?

test_skb_trace__nf() repeats almost the entire body of
test_skb_trace__udp(), including the name parameter despite having only
one caller.  Adding a READER_NETFILTER case to enum udp_reader_type and
only joining the cgroup for READER_CGRP_SKB would avoid duplicating
this setup and teardown.

[ ... ]

> +	reset_skb_trace_test_state(skel);

[Severity: Medium]
Does reset_skb_trace_test_state() (and is_map_empty() below) overflow
the stack on 32-bit userspace?

meta_map uses a BPF pointer key (__type(key, struct __sk_buff *)), so
map->key_size is always 8 bytes under the BPF ABI.  Both helpers pass a
local void *key to bpf_map_get_next_key() and bpf_map_delete_elem():

tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c:reset_skb_tra=
ce_test_state() {
	int fd =3D bpf_map__fd(skel->maps.meta_map);
	void *key;

	while (!bpf_map_get_next_key(fd, NULL, &key))
		bpf_map_delete_elem(fd, &key);
}

On 32-bit builds where sizeof(void *) is 4, map_get_next_key() copies
8 bytes into that 4-byte stack slot and bpf_map_delete_elem() reads
4 bytes past it.  Using __u64 key in both helpers matches the BPF key
size across architectures.

[ ... ]

> +	tc_opts.prog_fd =3D bpf_program__fd(skel->progs.tc_meta_write);
> +	ret =3D bpf_tc_attach(&tc_hook, &tc_opts);

[Severity: Low]
Can write_meta() leak an entry in meta_map when bpf_trace_skb() fails?

In test_xdp_meta.c, write_meta() inserts into meta_map before calling
bpf_trace_skb():

tools/testing/selftests/bpf/progs/test_xdp_meta.c:write_meta() {
	if (bpf_map_update_elem(map, &ctx, &meta_want, BPF_NOEXIST))
		return;
	if (bpf_trace_skb(ctx, 0))
		return;
	__sync_fetch_and_add(&tracked_count, 1);
	write_done =3D true;
}

When bpf_trace_skb() returns -EBUSY on a shared skb (for example under
packet capture), skb->traced stays 0 and skb_release never fires, so
skb_free() never deletes the entry and is_map_empty() fails.  If the
address is later reused by a traced skb, tracked_count also underflows.

Calling bpf_trace_skb() before bpf_map_update_elem(), or deleting the
entry on error, avoids both problems.

[ ... ]

> +	if (send_loopback_udp(server_fd))
> +		goto cleanup_reader;

[Severity: Low]
Should send_loopback_udp() check the return values of sendto() and
recvfrom()?

Both calls have their return values discarded and send_loopback_udp()
sets ret =3D 0 unconditionally, so send or receive failures (or a timeout)
are silently ignored and test_skb_trace__nf() continues as if UDP
delivery succeeded.

[ ... ]

> +	/* Wait for all tracked skbs to be freed */
> +	for (i =3D 0; i < 100 && skel->bss->tracked_count > 0; i++)
> +		usleep(10000);
> +	ASSERT_EQ(skel->bss->tracked_count, 0, "tracked_count");
> +	ASSERT_TRUE(is_map_empty(skel->maps.meta_map), "stash drained");

[Severity: Medium]
Can cross-CPU deferred freeing in skb_consume_udp() delay
trace_skb_release() past this 1-second wait?

The test task is not pinned to a CPU.  If it migrates between sendto()
and recvfrom(), the non-shared path in skb_consume_udp() calls
skb_attempt_defer_free() directly without calling
skb_release_head_state():

CPU0                              CPU1
sendto()
  alloc skb (alloc_cpu =3D 0)
  tc_meta_write()
    bpf_trace_skb()
    tracked_count++
  udp_queue_rcv_one_skb()
                                  (task migrates to CPU1)
                                  recvfrom()
                                    skb_consume_udp()
                                      skb_orphan()
                                      skb_attempt_defer_free()
                                        llist_add(..., defer_list[0])
                                        <-- trace_skb_release() not called
                                  poll tracked_count =3D=3D 0 (1s)
                                    <-- times out if CPU0 stays idle

With defer_count below half of sysctl_skb_defer_max,
skb_attempt_defer_free() does not kick a purge on CPU0, so
trace_skb_release() does not fire until CPU0 runs NET_RX_SOFTIRQ.  This
causes flaky failures here and unbounded map-reaping delays for
production users of skb_release on cross-CPU socket receive paths.

Emitting trace_skb_release() (or skipping deferral for traced skbs) in
skb_attempt_defer_free(), or before calling it in skb_consume_udp(),
would keep release notification prompt.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-bpf-meta-g=
ated-tracepoints-v2-0-2a3082d3420e@cloudflare.com?part=3D7
