Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734700;
	b=O7x3gn990z/vTNucfjO02WdTvkGL6XrqHPzKD/sQDODHBsAANjy/UUGdN3u21z0c/b12
	 SD3Y6xtbtmweCMztli5GMpRG3POA5no2/HTTqxSFRofL1otWu2Nt/s+oi6zVqSR9Mb+0u
	 uF0AVu2PntSbqtE6AoZtBiggWQpD6V0DYQN4rlewiBjFqrgXbcEJ3yCjw9bPCzKPzaAV+
	 tq0HkFIKnFqN07KDh7AFKBF8dJ552Is2+txP3S1I5Inxmriecd/6P3cIAj3U1pdFwxRDk
	 FRIdWnL4X/jHXBd6RTmUtHPrT2xUhq6007LN2SBnpUQ3LTq3O1sdyPjb0Gz9MU5prIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734700;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eUZMELyNdiuoTbk3EGB3nKdm2xjlXNdcnM2UGqAxHOE=;
	b=DQ+8QMIFZLlVQbIZ+G3WaNeocWLb1I7JxrCskzfvAMKJs3/jtMeaass06fLcv8qsIRtU
	 UjGSuIzkDAzk9fvWUQfaL7Eju/VxpwcK5B6d93wm+ddFwxt1t9UrCBtCZukv2Y7HTwgzX
	 Z02AmXZnn9kCXqFkzPKfkVGv5IlKDz/jsh5Ktm77GXeQnXNy+USG2BacQhvAKV3P76n/l
	 ykfdKSSZ0nyqFEcpoOzqslPJmXOC87Db4jgtxFdB2VgUZiOAp3Jib8hUDpd+OkMauGxLf
	 tiiMrE8fYQtO+BpPZVziSe0G4ni5iTGt9nI+VmZZowg7J/00vdgAX+jvd1pfM4XRaKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HlU05F3u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82903606A333
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 12:58:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HlU05F3u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D2401F00A07;
	Tue,  8 Dec 2026 12:58:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734700;
	bh=eUZMELyNdiuoTbk3EGB3nKdm2xjlXNdcnM2UGqAxHOE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HlU05F3uFDDr8wc+7vLjXb+/SGk1bflWqofVqO+SLZjRqk9M5Ii9DGzlkDaVEvInm
	 WUbL2kz6Kf6gZ10o0HJqOmUOkd391vxqkO9LHHeSPYLW+Cw3J1lYLdcFx7lDLWWgiR
	 RuxDJ029BjPc4T79Pf2iLe44Ez8bi+hSczZVVoSRg0hfWGjatlu1y0rRBkql9u3hxu
	 DO4+ETfGlWDcTk+hD12wxek0RRGXcgrglOxqdCwohJA1EratRk7Vq5mEJzeccg7394
	 FBFmiFkna5EqIDJZGkYCjvgP9PN+pBeKPLwzEeQgOtlbFH+1XTFzgAwKq4agiC19tV
	 GgRRhrmoudmIQ==
Message-ID: <sashiko-outbox-256546@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 02/10] selftests/bpf: Basic tests for
 metadata passing with gated skb tracepoints
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jakub Sitnicki" <jakub@cloudflare.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261207-bpf-meta-gated-tracepoints-v2-2-2a3082d3420e@cloudflare.com>
References: <20261207-bpf-meta-gated-tracepoints-v2-0-2a3082d3420e@cloudflare.com>
 <20261207-bpf-meta-gated-tracepoints-v2-2-2a3082d3420e@cloudflare.com>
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
Date: Tue, 08 Dec 2026 12:58:19 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] selftests/bpf: 32-bit stack overflow from void *key on 8-byte
  meta_map
- [Low] selftests/bpf: write_meta() leaks meta_map entry when
  bpf_trace_skb() fails
- [Low] selftests/bpf: unused write_done/bpf_misc.h and inaccurate
  commit message
- [Low] selftests/bpf: missing NULL check for xdp_prog in
  __test_tuntap()
--

commit 636c7431c571f2cf924bc4b7dff43a6261b2cdd6
Author: Jakub Sitnicki <jakub@cloudflare.com>

selftests/bpf: Basic tests for metadata passing with gated skb tracepoints

This commit adds a write_read selftest subtest that stashes per-packet
metadata in a hash map keyed by the skb address, marks packets with
bpf_trace_skb(), and reclaims entries from tp_btf/skb_release.

> diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.=
c b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> index 448807676176c..6adbe31cdf707 100644
> --- a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> +++ b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c

[ ... ]

> @@ -693,3 +704,61 @@ void test_xdp_context_lwt_encap(void)
> =20
>  	test_xdp_meta__destroy(skel);
>  }
> +
> +static bool is_map_empty(struct bpf_map *map)
> +{
> +	void *key;
> +
> +	return bpf_map_get_next_key(bpf_map__fd(map), NULL, &key) &&
> +	       errno =3D=3D ENOENT;
> +}
> +
> +static void reset_skb_trace_test_state(struct test_xdp_meta *skel)
> +{
> +	int fd =3D bpf_map__fd(skel->maps.meta_map);
> +	void *key;
> +
> +	while (!bpf_map_get_next_key(fd, NULL, &key))
> +		bpf_map_delete_elem(fd, &key);

[Severity: Medium]
Can passing &key as a void * overflow the stack on 32-bit userspace?

meta_map uses __type(key, struct __sk_buff *), and libbpf sets the BTF
pointer size to 8 bytes, so map->key_size is always 8.  On 32-bit
userspace where sizeof(void *) is 4, bpf_map_get_next_key() overflows
key by 4 bytes, and bpf_map_delete_elem() reads 4 bytes past it.

On 32-bit kernels, map_check_btf() also rejects the map with -EINVAL
because btf_type_id_size() resolves BTF_KIND_PTR to sizeof(void *)
instead of 8.  Using __u64 for both the meta_map key type and key here
avoids both mismatches.

[ ... ]

> +static void test_skb_trace__tuntap(struct test_xdp_meta *skel)
> +{
> +	struct bpf_link *link;
> +	int i;
> +
> +	reset_skb_trace_test_state(skel);
> +
> +	link =3D bpf_program__attach(skel->progs.skb_free);
> +	if (!ASSERT_OK_PTR(link, "prog_attach"))
> +		return;
> +
> +	__test_tuntap(SKB_TRACE_NETNS, NULL /* xdp */, skel->progs.tc_meta_writ=
e,
> +		      skel->progs.tc_meta_read, &skel->bss->test_pass);

[Severity: Low]
Does __test_tuntap() handle a NULL xdp_prog?

Unlike tc_prio_2_prog, __test_tuntap() calls bpf_program__fd(xdp_prog)
unconditionally and passes the result to bpf_xdp_attach().  With NULL,
bpf_program__fd() returns -EINVAL (-22), which only succeeds because
dev_change_xdp_fd() treats any negative fd as a detach no-op.

Guarding bpf_xdp_attach() with if (xdp_prog) avoids passing an error
code as a program fd.

> diff --git a/tools/testing/selftests/bpf/progs/test_xdp_meta.c b/tools/te=
sting/selftests/bpf/progs/test_xdp_meta.c
> index 08b03be0b891c..2c841c7bd9790 100644
> --- a/tools/testing/selftests/bpf/progs/test_xdp_meta.c
> +++ b/tools/testing/selftests/bpf/progs/test_xdp_meta.c

[ ... ]

> @@ -689,4 +691,60 @@ int helper_skb_change_proto(struct __sk_buff *ctx)
>  	return TC_ACT_SHOT;
>  }
> =20
> +struct {
> +	__uint(type, BPF_MAP_TYPE_RHASH);
> +	__uint(map_flags, BPF_F_NO_PREALLOC);
> +	__uint(max_entries, 128);
> +	__type(key, struct __sk_buff *);
> +	__type(value, __u8[META_SIZE]);
> +} meta_map SEC(".maps");
> +
> +bool write_done;
> +int tracked_count;

[Severity: Low]
Is write_done needed?  It is set in write_meta() and cleared in
reset_skb_trace_test_state(), but nothing ever reads or asserts it.

Also, #include "bpf_misc.h" added at the top of this file is unused.
In the commit message, write_read is described as reading metadata back
"after a device round trip", whereas tc_meta_write and tc_meta_read run
back-to-back at priorities 1 and 2 on the same tap0 ingress hook.

> +
> +static void write_meta(struct __sk_buff *ctx, void *map)
> +{
> +	if (bpf_map_update_elem(map, &ctx, &meta_want, BPF_NOEXIST))
> +		return;
> +	if (bpf_trace_skb(ctx, 0))
> +		return;
> +	__sync_fetch_and_add(&tracked_count, 1);
> +	write_done =3D true;
> +}

[Severity: Low]
Does write_meta() leak the meta_map entry if bpf_trace_skb() fails?

bpf_trace_skb() can return -EBUSY on a shared skb without setting
skb->traced.  Returning early leaves the inserted entry in meta_map
without incrementing tracked_count, so skb_free() either never reclaims
it or later decrements tracked_count below zero if the address is reused.

Calling bpf_trace_skb() before bpf_map_update_elem(), or deleting the
entry on failure, avoids the leak and underflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-bpf-meta-g=
ated-tracepoints-v2-0-2a3082d3420e@cloudflare.com?part=3D2
