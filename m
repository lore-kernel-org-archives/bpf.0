Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734702;
	b=5oOrbAwXuwai2Rz5qg4zAikilfoK5+pCYtIOMUa+ZRgr/dYQFAYoZw9PlE7CLbWAi28o
	 +E+uqXW3par3tx/hrxUiz32tqSFxc8ATRFWHBpgDCMsS68qcdJAJY7nmImbE6A4NzykG+
	 OFMBfYxDVrRHLjusq1md5OJngomXu7OATMJCt5a/4ritPoAsNmLbuF6AlNL3oVrZ6Mnaa
	 CbJvkIVtABn3lKXpyS5X0yj3ehMfu5g0LK692HQqy01rxo7BHUFqpsn1HGZlubDDSNUc8
	 p/uXdamomknvDkA1A9sS/luyKujBQfwJrvATHA0acbNegEq75/XdAeVOMjqZSHdILpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734702;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H0wFDE97ZcwA4qVVbi06tEaVGQE5dqDrnybWpHPNQU4=;
	b=zNFmtHNbG4LHNRAkQ1iu/eB6Fx1Lb6lACt5tce9Kubid0Lbdq33I8SB0xhJV6wvP5Ty1
	 Y9YVIFDerDzqmH7olNxRbkMwy1FIYYwQjHYRRvxBjJrIwiNxUYharXKN7O5nfy6iKpjuF
	 S57IqN6f6/B05Os6ECdyOwzsx3uGwHBNqgcSu42MmTcfGR8EC5VaaKahzSmzaX4U9gRt8
	 MLP1dMhBuo/FmY9UC/7SIvhU0X0A3gL8wnH4J00PvxboBAedns82CACsQaASiP3dVRUT9
	 0k6vzpFXrRwUlc0LTdxAxrh3QMaGcSzPNkJ7oJU6CImxebIthSGe/x+8ILVunOcv8sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XjPTiDwM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD1E606A33C
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 12:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XjPTiDwM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E968F1F0092B;
	Tue,  8 Dec 2026 12:58:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734702;
	bh=H0wFDE97ZcwA4qVVbi06tEaVGQE5dqDrnybWpHPNQU4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XjPTiDwMUz/z2KaNQXILyPBJ7CV70mPqULbPiRZrI1yucs8rzoYgarQHFU5Xmc0zw
	 k+HBP/QPEDwXlecbhFroS3fLMXhJC8V487z/caM1oZgdav/n3TkQdnIeReoUUJnYxo
	 plqoX4BvNjMidqMuGOlkNxnhF5tNjjusbNZRf8Fleq2m2NjHb5O+gbEDNCeYUUZjSf
	 tVLkHe/cei86pLDUqmIOGY79M0aX7yF6TeUL+LdgEpcS+rXpkqOtXNJokeiLoCf/US
	 wMWLcTcBdxQ78zOY3JBOmLye/3m+bu0RVMyIOkmfp61zBDDVT/7hSEYrZZOP155v4V
	 EEIeHPtM52S1w==
Message-ID: <sashiko-outbox-256549@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 05/10] selftests/bpf: Test passing metadata
 to sock_ops and LSM hooks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jakub Sitnicki" <jakub@cloudflare.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261207-bpf-meta-gated-tracepoints-v2-5-2a3082d3420e@cloudflare.com>
References: <20261207-bpf-meta-gated-tracepoints-v2-0-2a3082d3420e@cloudflare.com>
 <20261207-bpf-meta-gated-tracepoints-v2-5-2a3082d3420e@cloudflare.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/bpf: stack overflow on 32-bit userspace from void *
  map key
- [Low] selftests/bpf: unused copy_link variable in
  test_skb_trace__tcp_ingress()
--

commit ecd9fab31a67a60154b2c3b168463b4e0d688640
Author: Jakub Sitnicki <jakub@cloudflare.com>

selftests/bpf: Test passing metadata to sock_ops and LSM hooks

This commit adds TCP ingress cross-hook metadata selftests that attach a
TC ingress program on loopback to tag skbs with bpf_trace_skb() and read
the stashed metadata from sock_ops and LSM inet_conn_established hooks.

> diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.=
c b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> index aa1935af10455..4d2ae0cb813cf 100644
> --- a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> +++ b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c

[ ... ]

> @@ -1081,6 +1082,114 @@ static void test_skb_trace__udp(struct test_xdp_m=
eta *skel, const char *name,
>  	netns_free(ns);
>  }
> =20
> +enum tcp_reader_type {
> +	READER_SKOPS,
> +	READER_LSM,
> +};
> +
> +/* Test metadata passing across TC ingress -> TCP reader hook */
> +static void test_skb_trace__tcp_ingress(struct test_xdp_meta *skel, cons=
t char *name,
> +					enum tcp_reader_type reader)
> +{
> +	LIBBPF_OPTS(bpf_tc_hook, tc_hook,
> +		    .ifindex =3D 1 /* IFINDEX_LO */,
> +		    .attach_point =3D BPF_TC_INGRESS);
> +	LIBBPF_OPTS(bpf_tc_opts, tc_opts, .handle =3D 1, .priority =3D 1);
> +	struct bpf_link *reader_link =3D NULL, *copy_link =3D NULL;

[Severity: Low]
Is copy_link leftover dead code?  It is initialized to NULL, never
assigned in test_skb_trace__tcp_ingress(), and only passed to
bpf_link__destroy() on cleanup.

[ ... ]

> +	reset_skb_trace_test_state(skel);

[Severity: Medium]
Can this overflow the stack on 32-bit userspace?

meta_map in tools/testing/selftests/bpf/progs/test_xdp_meta.c declares
__type(key, struct __sk_buff *), which resolves to an 8-byte key_size
from the 64-bit BPF BTF.  Both reset_skb_trace_test_state() and
is_map_empty() pass a local void *key to bpf_map_get_next_key():

tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c:reset_skb_tra=
ce_test_state() {
	int fd =3D bpf_map__fd(skel->maps.meta_map);
	void *key;

	while (!bpf_map_get_next_key(fd, NULL, &key))
		bpf_map_delete_elem(fd, &key);
    ...
}

On 32-bit userspace where sizeof(void *) is 4, map_get_next_key() copies
8 bytes into &key when meta_map is non-empty (for example at the start
of tc_to_skops if teardown FIN/ACK packets from tc_to_lsm were tagged
before the TC hook was detached), overflowing the stack by 4 bytes, and
bpf_map_delete_elem() reads 4 bytes past key.  Using __u64 key in both
helpers avoids the mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-bpf-meta-g=
ated-tracepoints-v2-0-2a3082d3420e@cloudflare.com?part=3D5
