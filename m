Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797896481;
	b=wpemgATZsyD1BLhQE0+UMmvpR9fyilbhDPWa0Sw0Te0re7AxKDoRs7sm8EibkZUC0sl3
	 3SC7NL9MSXb4+n2WjiC04KCHcX+LyeNqKg/Feol8UKuwJDTBfpRzHUhLWnE4JZ809ZNOx
	 SubZH0k8VqpswMwC5ojgnwKv88AwByKdoFthKkxJ91AMsPQIBxcp/knUQ94CM7lZmnGii
	 gSGlPys6kMDP2g1unsn6vuzWOAuFvsEhYo9RmIms0hi8obEBL+n0Kil0QA84ETt4KXBy2
	 oCMKkglhxwGXHHzCSxQC2IyzX0iqspjWSy3ZJ+UruR3KF7fiaI5pe7K+O1RW5Y5LQJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797896481;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Kz6y/aXLBjJls4NTYAfVmKGe1jdPyrZj/ioB7IiFs+E=;
	b=dMe7Uo93qKBRlWE2fbOPqBiYUcayY5fcrXAUsXqGIVRDRKdX5ViA6cPK3x2LOPGYQMng
	 OizyvgLPzT3OJsil7XybAkcg0g0Q4TBmZ7F2lnCmbwpM+H3YnePThm2kOUooiqEid6cQ/
	 S6ZmFfihtCln/tipaAsqKVN1wyiIlS+OmwhzNTyZjO9i8Rqa7feOo4X+bJf/tfFEzokGM
	 /GMoNFsUS6NJ4kfxIUAICZmcr3HKEHbwfR+R1hQYaVSQWuuQPcpv0bwEczLdId4IZUf9g
	 OP9KgcYMdLhcc7sDGBzJ728xw8uf7dwxhBr2mh5eeQIFegq7YgHRWjjULto2nDYwmug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OygZKX1f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 012E4606A31A
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 23:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OygZKX1f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A77721F000D9;
	Mon, 21 Dec 2026 23:41:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797896480;
	bh=Kz6y/aXLBjJls4NTYAfVmKGe1jdPyrZj/ioB7IiFs+E=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=OygZKX1fpCrRRa4G7+T2YiBR76DL1WX6VRksqRGinSKtceD8BYgTegsO3ghal66ja
	 pUce1G/XPrS8QDMOAp7P4n6da0w9K+Bre+AJFVksFbSadEeULRI9gBOlLT6yah/7IX
	 RyDZaA7EfRJbBCPO/ysQIpy0YHEyi/xA/O7XqRNqSu5AjvClzgIufXG3G+6V+ODju6
	 RRDP7edlxXGwtokVzMNEiy/fMWLCAnEqa9axnnQGQuQYxWD7mYmDOV2JRVof911mZW
	 plFeV3yKXgMzQi7zYYTa9cILrQfBW/WXKS/Zn4xREV4Sw2eOUSavfybuju9zXcG0/V
	 w0NUZPcsk9BjQ==
Message-ID: <sashiko-outbox-283494@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 6/6] selftests/bpf: Test ranges of callbacks,
 ctx fields, rodata and stack
Reply-To: sashiko-reviews@lists.linux.dev
To: "Swarn Priya" <priya13swarn@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261221231643.4148390-7-priya13swarn@gmail.com>
References: <20261221231643.4148390-1-priya13swarn@gmail.com>
 <20261221231643.4148390-7-priya13swarn@gmail.com>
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
Date: Mon, 21 Dec 2026 23:41:20 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] bpf: check_map_mem_read() rejects var-off reads on
  multi-entry frozen arrays
- [Medium] selftests/bpf: shared .bss map weakens verifier bounds tests
  and ordering
- [Medium] bpf: bpf_skb_field_max() returns unshifted PKT_TYPE_MAX on
  big-endian
--

commit cc5374331f3d5e34b0afee0f65d7dac01d058c88
Author: Swarn Priya <priya13swarn@gmail.com>

selftests/bpf: Test ranges of callbacks, ctx fields, rodata and stack

This commit adds BPF verifier selftests covering range tracking for
bpf_loop() indices, array map keys in callbacks, narrowed __sk_buff
fields, variable-offset reads from .rodata, and variable-offset reads of
spilled stack scalars.

> diff --git a/tools/testing/selftests/bpf/progs/verifier_const.c b/tools/t=
esting/selftests/bpf/progs/verifier_const.c
> index e118dbb768bfc..908707b5b8df0 100644
> --- a/tools/testing/selftests/bpf/progs/verifier_const.c
> +++ b/tools/testing/selftests/bpf/progs/verifier_const.c
> @@ -95,4 +95,30 @@ int BPF_PROG(bprm, struct linux_binprm *bprm)
>  	return 0;
>  }
> =20
> +const volatile __u8 entries_below_64[16] =3D {
> +	3, 61, 4, 1, 59, 9, 2, 6, 53, 5, 8, 47, 7, 0, 33, 12
> +};
> +
> +const volatile __u8 entry_64[16] =3D {
> +	3, 61, 4, 1, 59, 9, 2, 6, 53, 5, 8, 47, 7, 0, 33, 64
> +};
> +
> +__u8 table_64[64];
> +
> +SEC("tc/ingress")
> +__description("rodata: read at a variable offset gets the range of the e=
ntries")
> +__success
> +int rodata_var_off_range(struct __sk_buff *skb)
> +{
> +	return table_64[entries_below_64[skb->len & 15]];
> +}

[Severity: Medium]
Does check_map_mem_read() from commit "bpf: Bound a read-only map read at
a variable offset" regress variable-offset reads on frozen multi-entry
array maps?

When bpf_map_is_rdonly(map) and map->ops->map_direct_value_addr are set,
check_map_mem_read() calls mark_rdonly_read_range() without checking
map->max_entries =3D=3D 1:

kernel/bpf/verifier.c:check_map_mem_read() {
	...
	if (bpf_map_is_rdonly(map) && map->ops->map_direct_value_addr) {
		err =3D mark_rdonly_read_range(map, reg, off, size, is_ldsx,
					     &regs[value_regno]);
		if (err !=3D -ENOENT)
			return err;
	}
}

For a frozen BPF_F_RDONLY_PROG BPF_MAP_TYPE_ARRAY with max_entries > 1,
mark_rdonly_read_range() calls bpf_map_direct_read() ->
array_map_direct_value_addr(), which returns -ENOTSUPP.

Because check_map_mem_read() only falls back to mark_reg_unknown() on
-ENOENT, valid programs doing variable-offset reads under 256 bytes on
such maps are now rejected with -ENOTSUPP.  Checking map->max_entries =3D=
=3D 1
or treating -ENOTSUPP as -ENOENT would preserve the fallback.

[ ... ]

> diff --git a/tools/testing/selftests/bpf/progs/verifier_ctx_rewritten.c b=
/tools/testing/selftests/bpf/progs/verifier_ctx_rewritten.c
> index 5feba7e1af733..8284deb55ad5b 100644
> --- a/tools/testing/selftests/bpf/progs/verifier_ctx_rewritten.c
> +++ b/tools/testing/selftests/bpf/progs/verifier_ctx_rewritten.c
> @@ -57,4 +57,39 @@ int skb_merge_loads(struct __sk_buff *skb)
>  }
>  #endif
> =20
> +__u8 ctx_table_8[8];
> +__u8 ctx_table_2[2];

[Severity: Medium]
Does placing these lookup tables in the shared .bss section weaken the
bounds checks and make the negative tests depend on symbol layout?

libbpf combines all default .bss globals into one BPF_MAP_TYPE_ARRAY
sized to the whole section, and the verifier checks PTR_TO_MAP_VALUE
against map->value_size rather than individual C arrays.

Here ctx_table_8 and ctx_table_2 share a 10-byte .bss map, so
ctx_pkt_type_range() accepts pkt_type up to 9 instead of strictly 7, and
ctx_pkt_type_past_table() only fails if ctx_table_2 is placed after
ctx_table_8.

The same applies to table_64 in verifier_const.c, loop_table in
verifier_iterating_callbacks.c, and var_off_table in verifier_var_off.c.
Giving each table its own SEC(".bss.<name>") or SEC(".data.<name>")
section would match map->value_size to the exact array length.

> +
> +SEC("tc")
> +__description("ctx: pkt_type is at most 7")
> +__success
> +int ctx_pkt_type_range(struct __sk_buff *skb)
> +{
> +	return ctx_table_8[skb->pkt_type];
> +}

[Severity: Medium]
Will ctx_pkt_type_range() fail verification on big-endian kernels because
bpf_skb_field_max() returns the unshifted PKT_TYPE_MAX mask?

In commit "bpf: Give ranges to __sk_buff fields read from narrower
fields", bpf_skb_field_max() returns PKT_TYPE_MAX for pkt_type, which
check_mem_access() uses directly as the register upper bound.  Under
__BIG_ENDIAN_BITFIELD, PKT_TYPE_MAX is (7 << 5) =3D 224 because
bpf_convert_ctx_access() masks with PKT_TYPE_MAX and then right-shifts by
5, leaving the runtime value in [0, 7].

As a result, the verifier bounds skb->pkt_type to [0, 224] on big-endian
architectures and rejects ctx_pkt_type_range() as an out-of-bounds map
value access.  Returning 7 from bpf_skb_field_max() for pkt_type matches
the shifted value seen by BPF programs on all architectures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221231643.4148=
390-1-priya13swarn@gmail.com?part=3D6
