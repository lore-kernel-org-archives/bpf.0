Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734701;
	b=YfDRw/twZt/1Pier6TStNAQPC10SnoMSCoIRG4ORldiWGfEcXUo5nums286y1NLiccWp
	 ZF9GIlwpdHdxPo5tIRmg5h8imKSRNZ9C4JE4jAyhAsNEmBiT5YMd8YdS76gryOWuSZKsN
	 Gy4qbFoSWU47x1CBukJxKpfaL93UahB2mk/wWMMDy5Gru0L6HHQLeOtBppN+k+8CuIiJ0
	 wV3KpAEhhj/5Dan7ocaHfFBPYEwXR5fKM638UHTViTQVk+d+T3yEkA1iI8/4Oc3MtY1Cw
	 GE92NnSXNrvbQsQMU19fVio3Bpf7ibs4H3/aYlalksnKrAU/bFBzMlDbl/3TSdspCnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734701;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SwPPoqdf125MaNyjO0kvTUQVJ25jn2FBxdPACT617HE=;
	b=scKoyGNAfDmu9nOSPKUE4jXnZb7Y6E+PrGuL3SVBgYiq7q9QDaZzxN5MPMwYg9oRrJCU
	 +NxAViA9Nz/zWS2MiTPQ5KlRZos/kPiu5Wlx5Et0vp07P9bE0fqQOfR6olRZXqu6gFTzD
	 qfLewRnHqjyzMlC6oYMEJfgA8Uhyy+d7PitBS6Z8GjvPxM7jXcqBoMYuq2m5EdJ03Ox9t
	 S8Ym2ypZjCWxj9i+JuLim722jvMW2e2nLxnnPfsfjHjwb2UDHqN2rU7Okc/EptpGZW+GO
	 D4/KhRtmL5m2mGRJ2FA0SnsEVDBYzrB1lpQ//TtvVVyR8JseExEBn53x02sqMo7nKhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ko40kSLQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1558606A33F
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 12:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ko40kSLQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 636E61F00A06;
	Tue,  8 Dec 2026 12:58:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734701;
	bh=SwPPoqdf125MaNyjO0kvTUQVJ25jn2FBxdPACT617HE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ko40kSLQWm8Fye3JES6XNAe8rqQKZR3RJddq3i0B1AtaCLpAd24/3p8sGohozHCnN
	 d8moYnlW88d+7KeW7nB3MFdkJyweOCege6Huk5SlmiKD6Fpg2dCznz6AUk0QtUp0rL
	 mtfLHuSRdpUoUDUat/lnMeybpfVNZDYsDF5OoDvpmAqnP+GDeROO+FT0CxChZJxOFb
	 CVCaQlC5bpLKfkXtodNjemMolWNLoPVJB63o57yxOCc3Jrmos91AyruRYAr2dbAHSm
	 s8mX0C1M0OwCHpFL5kiLFYwSD+QRqO+qDEvc8ddvn+T05mN5CPLTLhe8zu6FkMfpDg
	 fEUDb10GletRA==
Message-ID: <sashiko-outbox-256548@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 04/10] selftests/bpf: Test metadata passing
 to cgroup_skb and sk_filter hooks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jakub Sitnicki" <jakub@cloudflare.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261207-bpf-meta-gated-tracepoints-v2-4-2a3082d3420e@cloudflare.com>
References: <20261207-bpf-meta-gated-tracepoints-v2-0-2a3082d3420e@cloudflare.com>
 <20261207-bpf-meta-gated-tracepoints-v2-4-2a3082d3420e@cloudflare.com>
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
Date: Tue, 08 Dec 2026 12:58:21 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] selftests/bpf: flaky tracked_count timeout in
  test_skb_trace__udp() on SMP
- [Medium] selftests/bpf: 32-bit stack overflow with void * key in
  meta_map helpers
- [Low] selftests/bpf: unchecked sendto() and recvfrom() in
  send_loopback_udp()
- [Low] selftests/bpf: leaked meta_map entry on bpf_trace_skb() error in
  write_meta()
- [Low] selftests/bpf: stale skb_ext references in test_xdp_meta.c and
  UDP test
--

commit 47d12f60ba087bb8ed7ea2fc7a40bbe4d14ec435
Author: Jakub Sitnicki <jakub@cloudflare.com>

selftests/bpf: Test metadata passing to cgroup_skb and sk_filter hooks

This patch adds cross-hook metadata selftests that attach tc_meta_write on
loopback ingress, send a UDP datagram over loopback, and verify that
cgroup_skb/ingress and socket filter programs can read the stashed metadata
back from meta_map.

> diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.=
c b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> index c32b6e89d6360..aa1935af10455 100644
> --- a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> +++ b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> @@ -956,3 +956,143 @@ void test_skb_trace_basic(void)
> =20
>  	test_xdp_meta__destroy(skel);
>  }
> +
> +/* Send test_payload over loopback UDP to recv_fd */
> +static int send_loopback_udp(int recv_fd)
> +{

[ ... ]

> +	addr.sin_port =3D port;
> +	sendto(fd, test_payload, TEST_PAYLOAD_LEN, 0,
> +	       (void *)&addr, sizeof(addr));
> +	recvfrom(recv_fd, buf, sizeof(buf), 0, NULL, NULL);
> +	ret =3D 0;

[Severity: Low]
Should send_loopback_udp() check the return values of sendto() and
recvfrom()?

Both calls are currently unchecked and ret is set to 0 unconditionally,
even though test_skb_trace__udp() checks the return value to bail out
before polling.  If sendto() fails, recvfrom() blocks until the 3-second
SO_RCVTIMEO expires and the caller still spins for another second on
test_pass with no syscall error reported; a short read or drop in
sk_filter_meta_read() would also go unnoticed.  Asserting both return
TEST_PAYLOAD_LEN would catch these immediately.

[ ... ]

> +/* Test metadata passing across TC ingress -> UDP reader hook */
> +static void test_skb_trace__udp(struct test_xdp_meta *skel, const char *=
name,
> +				enum udp_reader_type reader)
> +{

[ ... ]

> +	reset_skb_trace_test_state(skel);

[Severity: Medium]
Can reset_skb_trace_test_state() and is_map_empty() overflow the stack on
32-bit userspace builds?

meta_map declares __type(key, struct __sk_buff *), which libbpf always
sizes to 8 bytes.  Both reset_skb_trace_test_state() and is_map_empty()
declare void *key on the stack and pass &key to bpf_map_get_next_key()
and bpf_map_delete_elem().  When sizeof(void *) is 4 and meta_map is
non-empty, bpf_map_get_next_key() writes 4 bytes past key on the stack
and bpf_map_delete_elem() reads 4 bytes out of bounds.  Using __u64 key
instead avoids the size mismatch.

[ ... ]

> +	tc_opts.prog_fd =3D bpf_program__fd(skel->progs.tc_meta_write);
> +	ret =3D bpf_tc_attach(&tc_hook, &tc_opts);

[Severity: Low]
Does write_meta() leak the meta_map entry if bpf_trace_skb() fails?

tools/testing/selftests/bpf/progs/test_xdp_meta.c:write_meta() {
	if (bpf_map_update_elem(map, &ctx, &meta_want, BPF_NOEXIST))
		return;
	if (bpf_trace_skb(ctx, 0))
		return;
}

If bpf_trace_skb() returns an error (such as -EBUSY for a shared skb),
skb->traced is never set so skb_free() will not run to reap the entry,
leaving it in meta_map and failing the is_map_empty() check.  Calling
bpf_map_delete_elem() on that error path would clean it up.

[ ... ]

> +	/* Wait for all tracked skbs to be freed */
> +	for (i =3D 0; i < 100 && skel->bss->tracked_count > 0; i++)
> +		usleep(10000);
> +	ASSERT_EQ(skel->bss->tracked_count, 0, "tracked_count");
> +	ASSERT_TRUE(is_map_empty(skel->maps.meta_map), "stash drained");

[Severity: Medium]
Can this tracked_count wait time out on SMP when the test thread migrates
between sendto() and recvfrom()?

CPU0                              CPU1
send_loopback_udp()
  sendto()
    alloc skb (alloc_cpu =3D 0)
    tc_meta_write()
      tracked_count++
  <migrates to CPU1>
                                  recvfrom()
                                    udp_recvmsg() -> skb_consume_udp()
                                      skb_attempt_defer_free()
                                        queue on CPU0 defer_list
                                        (no purge kick, defer_count =3D=3D =
1)
                                  wait for tracked_count =3D=3D 0  <-- time=
s out

test_progs resets CPU affinity to all online CPUs between tests.  For an
unshared skb, skb_consume_udp() calls skb_attempt_defer_free() directly
without skb_release_head_state() or trace_skb_release().  With a single
skb queued against the default skb_defer_max of 128, no purge kick is
sent to CPU0, so if CPU0 has no NET_RX_SOFTIRQ activity during the
1-second loop, tracked_count stays 1 and meta_map is not drained.
Pinning CPU affinity around send_loopback_udp() would prevent the
cross-CPU deferral.

> diff --git a/tools/testing/selftests/bpf/progs/test_xdp_meta.c b/tools/te=
sting/selftests/bpf/progs/test_xdp_meta.c
> index 2c841c7bd9790..cb0fb53d9a308 100644
> --- a/tools/testing/selftests/bpf/progs/test_xdp_meta.c
> +++ b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
> @@ -747,4 +747,37 @@ int BPF_PROG(skb_free, struct sk_buff *skb, void *lo=
cation)
>  	return 0;
>  }
> =20
> +/* Read skb_ext from cgroup/skb ingress -- tests cross-hook survival */
> +SEC("cgroup_skb/ingress")
> +int cgrp_meta_read(struct __sk_buff *ctx)

[ ... ]

> +/* Read skb_ext from socket filter -- tests TC -> sk_filter path */
> +SEC("socket")
> +int sk_filter_meta_read(struct __sk_buff *ctx)

[Severity: Low]
These comments still refer to skb_ext rather than the stashed metadata in
meta_map, and test_skb_trace__udp() similarly joins "/skb_ext_udp".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-bpf-meta-g=
ated-tracepoints-v2-0-2a3082d3420e@cloudflare.com?part=3D4
