Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530601;
	b=0E9HYoB6V7P4qhgLM4BNepKEYc/ftOEJKABt+hXch98D9AevJoZqlVHRdNDLJV7DU8li
	 hIUX8LnHCliuC8SxCuTQ4r056mJVxYb0It1VPkqr+O9jRqt3Sw3IedQ5NRLNs28+l4csC
	 KPE2rNFybyXawj6RCBGfVIWjNCnkL3dKrUOjV1MrRyrIiqt3aYrIRFohvOYpqQ0nwpg0D
	 BiL695iW9gqT0le7c8K2aNrUYOPaLnIbXnlf0b5MN/lbVJy0JDARiwm5DJVFvS4yMamU7
	 xrTa1Uf0UZQPCaKAQMWITSM8JsuFnj5IO/CaDfM8WnXPdLGuwstqcgLp1doHz2qS1AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530601;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=EdasViUI2t/UmGlA3yEJXBYwRK0bMORB5+jl3tANKQk=;
	b=CiQ0XCrTTW064rGsjuit57HW2gWfrqDSbbqpFKpwvuqkQWHixwN82f8ykTTYqQqNGgC/
	 Jl8sxyLQFYqLo793CxtZXUYKlqtT04pvhKwk6dwyHEuGXD+fK1oQKmYrQ9FFnq4CP3H0V
	 5EFl1Ma6alJUqRK+3k50y0uP+65kQVlOhHPkSPUUxobIPvWyzxQQmJIGpnESGQ0J3Hl6M
	 Q2ecj6tvCd8hXMZuONvPO7QdRPzcXS+eLYfFR1d9q3zADD4RdRXlG/FEHlE2FVZOce32o
	 l9vgRd+DJcUxc56y9dZO67J1CtwVnLK9CZmyP0DZvlZMN1IAGfPXWZ+gbAeTi/C+nFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KA4ghfMz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12D32606A32D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:03:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KA4ghfMz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BEDA1F000DB;
	Thu, 17 Dec 2026 18:03:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530600;
	bh=EdasViUI2t/UmGlA3yEJXBYwRK0bMORB5+jl3tANKQk=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=KA4ghfMz+tMfiS1CURgIu6zbtARTsh05REFnHcEULV0fFNElRz/0h/oy1nRTdgLM5
	 59uZH9a1WcddAqNt6rxn81vT2tJNFEekQAgGj65ImVgPXWImW3QQ3YAkEdsuIEShZL
	 cph4/090MqypGFcOY/4nxA/AtptaZdPcWXnDNCBlwCzkVVLB5e/cuGzRJk142q7g8L
	 8wx0IyLIFT0Z470GZPkg1fuLUwm3iD89hZy4B+rH/JaA6upp0ehbhQNKrsfoOjslwN
	 ZX047NbL0cmbM26hbizbDc9z/n2jbIFspwcuXacD+NU95fgk6OOvKmdSm2K3RRW/gf
	 iBMjcu/U0Y60w==
Content-Type: multipart/mixed; boundary="===============5152310826486390505=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <2c9b3adfe39304d2bb83925377843f893b039cdf455f4201ce11209451f0125f@mail.kernel.org>
In-Reply-To: <19bb4211f81d9bf428a8ec2494e52e71fcf800ce.1797527076.git.memxor@gmail.com>
References: <19bb4211f81d9bf428a8ec2494e52e71fcf800ce.1797527076.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 28/36] bpf: Add the arena_type_cast instruction
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Thu, 17 Dec 2026 18:03:19 +0000 (UTC)

--===============5152310826486390505==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Add the arena_type_cast instruction

TL;DR: arena_type_cast to a struct with bitfields but no special fields may be
rejected at load with "invalid special fields", because btf_parse_fields()
returns -EINVAL; this contradicts the plain-copy semantics, and no selftest
covers it.

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c

[ ... ]

> +static struct bpf_typed_arena *typed_arena_register(struct bpf_verifier_env *env, u32 btf_id)
> +{

[ ... ]

> +	t = btf_type_skip_modifiers(btf, btf_id, &btf_id);
> +	if (!__btf_type_is_struct(t))
> +		return NULL;
> +	ta = find_typed_arena(env, btf_id);
> +	if (ta)
> +		return ta;
> +	tname = btf_name_by_offset(btf, t->name_off);
> +
> +	record = btf_parse_fields(btf, t, BPF_SPIN_LOCK | BPF_RES_SPIN_LOCK | BPF_TIMER | BPF_KPTR |
> +				  BPF_LIST_HEAD | BPF_LIST_NODE | BPF_RB_ROOT | BPF_RB_NODE |
> +				  BPF_REFCOUNT | BPF_WORKQUEUE | BPF_UPTR | BPF_TASK_WORK |
> +				  BPF_RCU_HEAD, t->size);
> +	if (IS_ERR(record)) {
> +		verbose(env, "struct %s has invalid special fields\n", tname);
> +		return ERR_CAST(record);
> +	}
> +	if (!record)
> +		return NULL;

Can a cast to a struct with no special fields but with a bitfield member
fail the program load here?  For example:

	struct node { struct node __arena *next; u32 used:1; u32 color:2; };
	n = arena_type_cast(p, struct node);

btf_parse_fields() calls btf_find_field(), which rejects a member whose bit
offset is not a multiple of 8 before it looks at the member type:

	member = btf_type_member(s->t) + i;
	off = __btf_member_bit_offset(s->t, member);
	if (off % 8)
		/* valid C code cannot generate such BTF */
		return -EINVAL;

A bitfield such as "u32 b:5" after "u32 a:3" has bit offset 3, so
btf_parse_fields() returns ERR_PTR(-EINVAL).  The same happens for a
bitfield in a nested struct, since btf_enter_struct() walks nested members.

The call chain is check_alu_op() -> check_arena_type_cast() ->
typed_arena_register() -> btf_parse_fields() -> ERR_PTR(-EINVAL), and the
verifier rejects the program with "struct node has invalid special fields".
This happens even though struct node has no special fields, and it needs no
arena map because the parse runs before the !map check.

The commit message and the UAPI comment say that for any other type dst is a
copy of src, and that a cast can be emitted for any pointer without knowing
which structs have special fields.  Map creation in map_check_btf() keeps
the ERR_PTR and treats the value as having no special fields, so the same
struct is accepted as plain data there.

The parse error cannot just be ignored, because a struct with both a kptr and
a bitfield would then be treated as plain memory.  Would it work to skip the
byte alignment check for bitfield members in btf_find_field(), since a
bitfield cannot hold a special field, or to fail the cast only when the
struct actually has candidate special fields?

No later commit in the series appears to change this, and the selftests in
verifier_typed_arena.c have no struct with a bitfield.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50113659715
--===============5152310826486390505==--
