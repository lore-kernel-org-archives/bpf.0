Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895884;
	b=ecnuaUlP9UyxXYCGY+BErVwhEzFni0jvZF+6syqbf2dWQLB8LzlNgLXaBucQZIKrnPuq
	 qns7u0j1uHDc4HM4Vf+pmQTd/+ksAsbloeBW+PlMq52WZgQTn5Ia1Kfve0m4VSVFLytrr
	 /d6AJ4ZlncQwoyUtHTipVBBJka3Z70uCpsUBb8h6X2SFD7yT+5absT59Qg3O+ejkVMdJg
	 iDn4Yl1kXlIU/RsCEwR4VgCXZfDIWnpxFFop30S4DzEnBls0UDasrPnfFPIHBiLQOgSjK
	 Xg5Bi5bT2oW491r676sdgWSIMU86WssUB+Y9P9WBD1pshvX5n+VpI+ka5MsGc7+QIUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895884;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/DE9UAgk9PGMF0ZYHrVN8bF0PT1VIqH4vKjl+51IIRo=;
	b=Ben0bYHDObw4vAJPqxhBHedttLmoFVOHXmZK8CJicip4XF5oRDRNWg71RfTTqYTK0920
	 56vrDX4BsyDPH8Q2Uu85x8w65/og0TfFbC2TJlwdC1maBtTWkAND5TMTpQ8qB1vUtlO7Q
	 Soxlv3THUCNb31OfgT/ET7Ee79MLCsDySxAVaV/Xlqu4jl/DtcjORSXDGRjz1fJowINX6
	 8oNICajxEV/iTnoxlQfqnzLDMNk+Y00MoPVF5GrByszgCTr+MkI0DttFSsxrKgCKDR9u3
	 0vuV3BJxNPzVyXtnOxDw9+oR927FPQ4AWFchf5kp4PdwTquL+rxxpdZlKJccb2dKItQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGnTnsvl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE6E606A681
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 23:31:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGnTnsvl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 287201F000D9;
	Mon, 21 Dec 2026 23:31:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797895884;
	bh=/DE9UAgk9PGMF0ZYHrVN8bF0PT1VIqH4vKjl+51IIRo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=cGnTnsvlroH2zi246DpUxwRqWYziTBbEjgmh3r53MaR9KTyBYaTD+xe1IRrI1TbAJ
	 kGwkXKDWNtEq7n/eSp0F+YVQAeyOJj1EuJp9AP4X27w9yzLGPyheei8ie7rUTzdXur
	 CSJkpANSeWGWhpgaOcUTwhYiXx/yajf4jKLrF82ME+BQRnXaB3kHXaWyf1DFoyxwpb
	 RCuM9MqelsPaJlYKBW1EMUZd//+JBFeaY9qDOYq+HdZmZOw/HKm0kESFDo2PsOy8IZ
	 P0PsYqHXIjnr3rSOjUEChEFDLtZRmg6eDG6Yuc89wGI9dR7VBQq9OcQy6Zus4fGwBh
	 vdZe9CzbwXPOQ==
Message-ID: <sashiko-outbox-283488@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 4/6] bpf: Bound a read-only map read at a
 variable offset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Swarn Priya" <priya13swarn@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261221231643.4148390-5-priya13swarn@gmail.com>
References: <20261221231643.4148390-1-priya13swarn@gmail.com>
 <20261221231643.4148390-5-priya13swarn@gmail.com>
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
Date: Mon, 21 Dec 2026 23:31:23 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] bpf: Spectre v1 bypass in mark_rdonly_read_range() without
  bypass_spec_v1
- [Medium] bpf: multi-entry frozen array variable-offset read fails with
  -ENOTSUPP
- [Medium] bpf: unaccounted verifier cost in mark_rdonly_read_range()
  loop
- [Medium] selftests/bpf: far_map_value.c silently disabled by
  mark_rdonly_read_range()
- [Low] bpf: multi-line comments violate BPF comment style
--

commit 9bc1796b2ebd7ecd9e13fa69b0b981e1c9585208
Author: Swarn Priya <priya13swarn@gmail.com>

bpf: Bound a read-only map read at a variable offset

This commit adds mark_rdonly_read_range() so the BPF verifier bounds
variable-offset reads from frozen read-only maps when the offset span is
under 256 bytes, and updates the far_rodata test in verifier_barrier.c
accordingly.

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> index 24f524e0d183b..bdc4fc45ce31b 100644
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c
> @@ -7753,6 +7753,54 @@ static int check_func_ptr_read(struct bpf_verifier=
_env *env, struct bpf_reg_stat
>  	return -EACCES;
>  }
> =20
> +/* Most offsets a read from a read-only map at a variable offset may take
> + * for the verifier to read the value at each of them.
> + */
> +#define RDONLY_READ_MAX_OFFS 256
> +
> +/* A read from a read-only map at a variable offset gives one of the val=
ues
> + * at the offsets the pointer may have: give the register their range.
> + * Example: a table of 16 bytes, all below 64, read at offset (x & 15)
> + * gives a number in [0, 63].
> + */

[Severity: Low]
BPF code uses the kernel multi-line comment style with the opening /* on
its own line.  The same applies to the expanded comment in
tools/testing/selftests/bpf/progs/verifier_barrier.c below.

[ ... ]

> +	for (o =3D reg_umin(reg); o <=3D reg_umax(reg); o++) {
> +		u64 val =3D 0;
> +
> +		if (!tnum_in(reg->var_off, tnum_const(o)))
> +			continue;
> +		err =3D bpf_map_direct_read(map, off + o, size, &val, is_ldsx);
> +		if (err)
> +			return err;

[Severity: Medium]
Should this loop charge its iterations to env->cost via bpf_add_cost()?

Neighboring scan helpers like check_func_ptr_read() account for their
loops, whereas mark_rdonly_read_range() runs up to 256 iterations per
load for free.  Since unprivileged verification holds bpf_verifier_lock,
repeated reads can amplify verification latency beyond the cost budget.

Each matching iteration also calls map->ops->map_direct_value_addr()
via bpf_map_direct_read() even though the map base address is invariant;
hoisting that lookup out of the loop avoids repeated indirect calls.

[ ... ]

> @@ -7798,6 +7846,12 @@ static int check_map_mem_read(struct bpf_verifier_=
env *env, struct bpf_reg_state
>  		__mark_reg_known(&regs[value_regno], val);
>  		return 0;
>  	}
> +	if (bpf_map_is_rdonly(map) && map->ops->map_direct_value_addr) {
> +		err =3D mark_rdonly_read_range(map, reg, off, size, is_ldsx,
> +					     &regs[value_regno]);
> +		if (err !=3D -ENOENT)
> +			return err;
> +	}

[Severity: High]
Can this break Spectre v1 mitigation when env->bypass_spec_v1 is false?

When !env->bypass_spec_v1, sanitize_ptr_alu() uses an upper-bound mask
that passes every offset in [0, alu_limit] unchanged with no nospec
barrier, while sanitize_speculative_path() only simulates offset 0.

Because mark_rdonly_read_range() only reads [reg_umin(reg),
reg_umax(reg)] matching reg->var_off, speculative execution can read an
excluded offset (such as offset 1 when reg is in [2, 3]) and load a
value outside the verified bounds.

An unprivileged socket filter can store a large length there and pass the
loaded scalar to bpf_skb_load_bytes() for speculative out-of-bounds
accesses.  Requiring env->bypass_spec_v1 (as check_func_arg() does for
ARG_PTR_TO_CONST_STR) or a nospec barrier would close this.

[Severity: Medium]
Does this regress variable-offset reads from frozen multi-entry array
maps?

array_map_direct_value_addr() returns -ENOTSUPP when map->max_entries
!=3D 1, and check_map_mem_read() only falls back to reg_unknown on -ENOENT.
Previously valid programs doing a variable-offset read (span < 256) from
a frozen multi-entry array map will now fail verification with -ENOTSUPP.

Checking map->max_entries =3D=3D 1 before calling mark_rdonly_read_range(),
or treating -ENOTSUPP like -ENOENT, would preserve the old behavior.

> diff --git a/tools/testing/selftests/bpf/progs/verifier_barrier.c b/tools=
/testing/selftests/bpf/progs/verifier_barrier.c
> index 0982873ed0c58..f6de10d631803 100644
> --- a/tools/testing/selftests/bpf/progs/verifier_barrier.c
> +++ b/tools/testing/selftests/bpf/progs/verifier_barrier.c
> @@ -682,9 +682,11 @@ __naked void log_of_speculative_state(void)
>  	"exit;");
>  }
> =20
> -static const volatile char bytes[4] =3D { 1, 2, 3, 4 };
> +static const volatile char bytes[4] =3D { 4, 2, 3, 4 };
> =20
> -/* const_fold.c does not follow 'r3 *=3D 2'. If it has r2 =3D 3, then r2=
 =3D=3D 4 is a verifier bug. */
> +/* const_fold.c does not follow 'r3 *=3D 2'. If it has r2 =3D 3, then r2=
 =3D=3D 4 is a verifier bug.
> + * The verifier reads r2 at offset 0, 1 or 2, so it may be 4 and the com=
pare stays.
> + */

[Severity: Medium]
Does the companion test serial_test_far_map_value() in
tools/testing/selftests/bpf/prog_tests/far_map_value.c need the same
update?

That test leaves its frozen array map all-zero, so
mark_rdonly_read_range() now folds r2 to constant 0 across [FAR_OFF - 17,
FAR_OFF - 16], making r2 !=3D 4 always-taken and r0 =3D r2 dead code.

Because far_map_value.c only checks that prog_load succeeds, the
constant-folding check is silently disabled.  Writing 4 at FAR_OFF - 17
before freezing the map would keep the branch alive.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221231643.4148=
390-1-priya13swarn@gmail.com?part=3D4
