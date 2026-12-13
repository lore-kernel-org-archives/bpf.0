Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202164;
	b=NdzNcs9cuIFMlMqDNFLDEALzNXszv5LaZQT9T6bic9JGWONH5SU6G6OQ6s8PHZMkSs13
	 cJMkXdtd7LtdNgVsgc4R51p19dmNA9LaVRmalY46KVZgsL5QqMYsdTp0IMO+O31xZLYFD
	 lzYOYq3+Qh+/b+IFp44HpCvy61RotDMoE1hFcmF7DB3/zAlPamzzWYAMbesDc+QqJifg1
	 Y35MznCpAee6F4/3GxD1ISyGrynYu92lgkAuK+hAvbdLKt+xqTCaH9Ibte0FUf+3yJqr2
	 WHgrAzjkidE8uQai9E8FsHADNq+UaapEuIUolfvP52lpvoqN9ZoIUmXPLDfYC5e8EXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202164;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2FhUr2fcEdloDEYtUgUzcHBZ+L4167F5pN7IaSnb7+Q=;
	b=fTUGVUFUbX3HYcOsoRSsW+FSfdXhaUNyvyyYJxFLeYfEYqI5KKVOzPAM3PK9Yea3dUva
	 L9wuohWLa8ZGG047dxg7DTY3H08ZlVMgk8x587c4SgafdFAm0CcgG8k1rsIsLgLtDmEH+
	 4bcE6bMVtCTsJ7nvm6XJRT39bh4w3avoqSc606FTFVNWZtTELbiKNe0QfjL7uB4jZCnfN
	 svYz/1MKpldQEyGbKjh+lhIzbLIUf5o7H0Z1j8BVqllZuWzLqY9fa9wAJ30ea7jZ21Not
	 Wmpwl5V0+fboflEilMt6kqO4m0fzIpo62ZKmzGL90zlhWOhNVt7U5DtmTvGfCEld9nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YOTzuWeA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F91606A327
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:49:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YOTzuWeA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 214C41F00936;
	Sun, 13 Dec 2026 22:49:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202164;
	bh=2FhUr2fcEdloDEYtUgUzcHBZ+L4167F5pN7IaSnb7+Q=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=YOTzuWeAkO3H8aUDkk03EHsFHrK93WTKSm4kZMYtpADu+Q9xNFU2wdHUS37h1ByyV
	 1rjSZudadrjiitCVqLaTHMB6UDxzXKdh8lpTHCa0rxLHZa3CXQ3zSAR9tdpj5sjUDl
	 FN6TTBxwxzmweZSdAww59PL3dA6u/SaOZhiIi9MWL+GTughu0cAz9PEPpftByedQrU
	 dqAhbd+yE7ugjjVuTgOne/1tO+Thla/mZZ64Vm3gadAbfm5Z6LjwjZqNXHv8szc+9I
	 J+4TgrvcJvnLZ1V9zCYihFgp1LD8ySW8K/DvrrZ8xyE23Omm4lEfVhhpaiGph+PTuU
	 cPmlrfFHq1qmQ==
Message-ID: <sashiko-outbox-267378@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 04/22] resolve_btfids: Untag functions whose
 result is ignored
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261213223126.3689016-5-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
 <20261213223126.3689016-5-alexei.starovoitov@gmail.com>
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
Date: Sun, 13 Dec 2026 22:49:23 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] bpf: resolve_btfids decode() skips insn->no_args on tail-call
  branches
- [Medium] bpf: resolve_btfids: merge_state() poisons visited flags with
  FLAGS_UNKNOWN
- [Medium] bpf: resolve_btfids: simulate_insn() mismodels arm64 ANDWrs
  and CSINCWr
- [Medium] bpf: resolve_btfids: simulate_insn() marks untaken cond tail
  call args used
- [Low] bpf: resolve_btfids mis-models __put_user_[1248] RAX input and
  RCX clobber
- [Low] bpf: resolve_btfids returns_void() treats NULL proto helpers as
  non-void
- [Low] bpf: resolve_btfids is_parent_func() re-decodes duplicate
  functions O(K*M)
- [Low] bpf: resolve_btfids: unbounded recursion in walk_path() can
  exhaust stack
- [Low] bpf: resolve_btfids: per-call-site calloc/free in
  text_flow_track_retval()
--

commit 05487efec4ff5410bbffd6f00beaffb8f1c158b9
Author: Alexei Starovoitov <ast@kernel.org>

resolve_btfids: Untag functions whose result is ignored

This commit tracks how callers use the return value of each direct call
during --fmodret_scan and prunes bpf_fmodret_retval tags from functions
whose result is ignored on all paths, as well as callees whose errors
they propagate.

> diff --git a/tools/bpf/resolve_btfids/fmodret_calls.c b/tools/bpf/resolve=
_btfids/fmodret_calls.c
> new file mode 100644
> index 0000000000000..6ac855c36ace1
> --- /dev/null
> +++ b/tools/bpf/resolve_btfids/fmodret_calls.c
> @@ -0,0 +1,112 @@

[ ... ]

> +static bool find_callee(const struct scan *s, const struct func *f, u32 =
i, struct call_site *call)
> +{
> +	const struct text_insn *insn =3D &s->flow.insns[i];
> +
> +	if (insn->kind < TEXT_BRANCH || insn->kind =3D=3D TEXT_RETURN || insn->=
target !=3D TEXT_NO_INSN)
> +		return false;
> +	call->callee =3D scan_func_at(s, insn->imm);
> +	return call->callee && !returns_void(call->callee);
> +}
> +
> +int collect_call_sites(const struct scan *s, struct func *f)
> +{
> +	u32 i;
> +
> +	for (i =3D 0; i < s->flow.nr_insns; i++) {
> +		struct call_site call =3D {}, *calls;
> +
> +		if (!find_callee(s, f, i, &call))
> +			continue;
> +		if (text_flow_track_retval(&s->flow, i, &call.retval))
> +			return -ENOMEM;
> +		if (returns_void(f))
> +			call.retval.returned =3D false;

[Severity: Low]
Can returns_void() misclassify void helpers that have f->proto =3D=3D NULL,
such as compiler .isra/.constprop/.part clones or duplicate-named static
functions?

returns_void() evaluates f->proto && !f->proto->type, so it returns false
when f->proto is NULL.  If such a void helper checks a callee's error and
returns early with the error still in the return register,
call.retval.returned stays true; callers of the void helper ignore its
return register, so prune_callee() then transitively strips valid tags
from the properly checked callee.

> diff --git a/tools/bpf/resolve_btfids/fmodret_scan.c b/tools/bpf/resolve_=
btfids/fmodret_scan.c
> index 6a40b1b035cbc..73225c46c9021 100644
> --- a/tools/bpf/resolve_btfids/fmodret_scan.c
> +++ b/tools/bpf/resolve_btfids/fmodret_scan.c

[ ... ]

> @@ -112,6 +114,12 @@ static int decode(struct scan *s, uint64_t addr, uin=
t64_t size)
>  		callee =3D scan_func_at(s, insn->imm);
>  		if (callee && returns_void(callee))
>  			insn->pointers =3D callee->pointers;
> +		insn->no_args =3D callee && callee->proto && !btf_vlen(callee->proto);

[Severity: Medium]
Does the `if (insn->kind !=3D TEXT_CALL) continue;` check right above this
leave insn->no_args always false for tail-call branches?

simulate_insn() expects insn->no_args to suppress w->arg_regs usage on
external TEXT_BRANCH and TEXT_COND_BRANCH tail calls as well.  On arm64,
X0 is both retval and args[0], so a caller that ignores foo()'s return
value and tail-calls a zero-argument function like rcu_read_unlock()
falsely marks X0 as used and fails to untag foo().  (insn->noreturn
should stay limited to TEXT_CALL so conditional tail branches keep their
fallthrough.)

> +		/* There are more, but they are rarely on an error path */
> +		insn->noreturn =3D callee && (!strcmp(callee->sym->name, "__stack_chk_=
fail") ||
> +					    !strcmp(callee->sym->name, "panic"));
> +		/* put_user() calls it from an asm, and values stay in caller-saved re=
gisters */
> +		insn->preserve_all =3D callee && !fnmatch("__put_user_[1248]", callee-=
>sym->name, 0);

[Severity: Low]
Does setting only preserve_all mismodel the register ABI of
__put_user_[1248] on x86-64?

Per arch/x86/lib/putuser.S, __put_user_[1248] takes the data value in
RAX/EAX and the address in RCX, returns 0 or -EFAULT in ECX, and clobbers
RBX.  Because simulate_insn() only adds w->arg_regs (which excludes RAX)
to uses, put_user(foo(), uptr) misses the RAX use and falsely prunes
foo() as ignored.  Also, forcing dst_regs to 0 fails to clear RCX from
s->retval_regs, so return put_user(0, get_uptr()) falsely propagates
returned =3D true to get_uptr().

[ ... ]

> +/* Static functions can share a name. Then subfunction G is that of the =
F which branches to it */
> +static bool is_parent_func(struct scan *s, const struct image_func *f, c=
onst struct image_func *g)
> +{
> +	u32 i;
> +
> +	s->flow.nr_insns =3D 0;
> +	if (image_func(s->img, f->name) || decode(s, f->addr, f->size))
> +		return true;
> +	for (i =3D 0; i < s->flow.nr_insns; i++)
> +		if (s->flow.insns[i].kind >=3D TEXT_BRANCH &&
> +		    s->flow.insns[i].imm - g->addr < g->size)
> +			return true;
> +	return false;
> +}
> +
>  /*
>   * Decode F and its cold subfunctions: compilers move unlikely blocks of=
 F to a
>   * symbol of their own, F.cold or F.__part.1. By name they follow F.
> @@ -135,9 +163,10 @@ static int decode_func(struct scan *s, const struct =
image_func *f)
>  	unsigned int nr =3D 1, i;
>  	int err =3D 0;
> =20
> -	for (g =3D f + 1; g < end && !strncmp(g->name, f->name, len) && g->name=
[len] =3D=3D '.'; g++)
> +	for (g =3D f + 1; g < end && !strncmp(g->name, f->name, len) && g->name=
[len] <=3D '.'; g++)
>  		if (nr <=3D MAX_SUBFUNCS &&
> -		    (!strncmp(g->name + len, ".cold", 5) || !strncmp(g->name + len, ".=
__part.", 8)))
> +		    (!strncmp(g->name + len, ".cold", 5) ||
> +		     !strncmp(g->name + len, ".__part.", 8)) && is_parent_func(s, f, g=
))
>  			funcs[nr++] =3D g;
>  	qsort(funcs, nr, sizeof(*funcs), cmp_addr);
>  	s->flow.nr_insns =3D 0;

[Severity: Low]
Can is_parent_func() re-decode the same duplicate-named static function f
on every candidate .cold/.__part. subfunction g?

When K static functions share a name, image_func(s->img, f->name) returns
NULL, so is_parent_func() runs a full decode() of f for each of the M
matching subfunctions, and decode_func() decodes f once more after the
loop.  Decoding f lazily once per decode_func() call would avoid O(K * M)
redundant disassemblies.

> diff --git a/tools/bpf/resolve_btfids/text_retval.c b/tools/bpf/resolve_b=
tfids/text_retval.c
> new file mode 100644
> index 0000000000000..9ac2ff1f453be
> --- /dev/null
> +++ b/tools/bpf/resolve_btfids/text_retval.c
> @@ -0,0 +1,128 @@

[ ... ]

> +/* Merge S into VISITED. Return true if that changed it and S still depe=
nds on the error */
> +static bool merge_state(struct path_state *visited, const struct path_st=
ate *s)
> +{
> +	bool changed =3D s->retval_regs & ~visited->retval_regs || s->flags & ~=
visited->flags;
> +
> +	visited->retval_regs |=3D s->retval_regs;
> +	visited->flags |=3D s->flags;
> +	return changed && (s->retval_regs || s->flags !=3D FLAGS_UNKNOWN);
> +}

[Severity: Medium]
Does ORing FLAGS_UNKNOWN (0xff) into visited->flags poison subsequent
paths that reach the same join instruction with concrete error-derived
flags?

If a path arrives with flags =3D=3D FLAGS_UNKNOWN (even a dead path with
retval_regs =3D=3D 0 where merge_state() returns false without walking the
instruction), visited->flags becomes 0xff.  When another path later
reaches that instruction with specific flags from eval_cmp() (such as
TEXT_LT_BELOW | TEXT_GT_ABOVE), s->flags & ~visited->flags is 0, so the
path is dropped before walk_path() can test flags !=3D FLAGS_UNKNOWN and
mark w->use->used =3D true, falsely untagging the callee.

[ ... ]

> +	case TEXT_MOV:
> +	case TEXT_SEXT32:
> +	case TEXT_SELECT:
> +	case TEXT_SELECT_IMM:
> +		src_regs =3D (may_be_true ? BIT(insn->src) : 0) |
> +			   (may_be_false ? uses & ~BIT(insn->src) : 0);
> +		uses =3D 0;
> +		break;

[Severity: Medium]
Does this mismodel arm64 ANDWrs and CSINCWr instructions?

In tools/bpf/resolve_btfids/text_mc_arm64.c, ANDWrs (with asr #31) and
CSINCWr are decoded as TEXT_SELECT with src =3D=3D src2 =3D=3D rn and cond =
=3D=3D 0,
while operand rm remains in insn->uses.  Because may_be_false is true,
uses & ~BIT(insn->src) puts BIT(rm) into src_regs and clears uses to 0.
When rm holds a callee's return value (such as return err < 0 ? x : 0),
simulate_insn() fails to set w->use->used =3D true and falsely propagates
retval_regs into rd, causing callers to transitively prune the callee as
if its error were returned unmodified.

[ ... ]

> +	case TEXT_BRANCH:
> +	case TEXT_COND_BRANCH:
> +	case TEXT_CALL:
> +		if (insn->target =3D=3D TEXT_NO_INSN && !insn->no_args)
> +			uses |=3D w->arg_regs;
> +		break;

[Severity: Medium]
Should TEXT_COND_BRANCH gate `uses |=3D w->arg_regs` on may_be_true?

For a caller like `int err =3D foo(); if (err =3D=3D -EBUSY) handle_ebusy(e=
rr);`,
eval_cmp() sets flags =3D TEXT_LT_BELOW | TEXT_GT_ABOVE, so at the
conditional tail call to handle_ebusy may_be_true is false and all other
errnos fall through ignoring err.  Adding w->arg_regs unconditionally
falsely sets w->use->used =3D true and leaves foo() tagged even though only
a single errno was checked.

[ ... ]

> +		simulate_insn(w, &s, insn, may_be_true, may_be_false);
> +		if (may_be_true)
> +			walk_path(w, insn->target, s);
> +		if (cond_branch && !may_be_false)
> +			return;
> +	}
> +}

[Severity: Low]
Can unbounded recursion in walk_path() overflow the stack on large or
heavily instrumented functions?

walk_path() recurses for every taken branch, including unconditional
TEXT_BRANCH jumps where the call to text_flow_fallthrough() prevents
tail-call elimination.  scan_run() raises the stack size to 8 MiB only
for worker threads 1..n-1, leaving thread 0 and single-threaded module
scans on the host RLIMIT_STACK.  An explicit heap worklist (iterating
directly on unconditional branches) would avoid stack exhaustion and the
pthread_attr_setstacksize() workaround.

> +
> +int text_flow_track_retval(const struct text_flow *flow, u32 call_idx, s=
truct text_retval_use *use)
> +{
> +	struct path_state s =3D { .retval_regs =3D BIT(flow->arch->retval), .fl=
ags =3D FLAGS_UNKNOWN };
> +	struct walk_ctx w =3D { .flow =3D flow, .use =3D use };
> +	unsigned int i;
> +
> +	*use =3D (struct text_retval_use){ .returned =3D flow->insns[call_idx].=
kind !=3D TEXT_CALL };
> +	if (use->returned)
> +		return 0;
> +	w.visited =3D calloc(flow->nr_insns, sizeof(*w.visited));
> +	if (!w.visited)
> +		return -ENOMEM;
> +	for (i =3D 0; i < flow->arch->nr_args; i++)
> +		w.arg_regs |=3D BIT(flow->arch->args[i]);
> +	walk_path(&w, text_flow_fallthrough(flow, call_idx), s);
> +	free(w.visited);
> +	return 0;
> +}

[Severity: Low]
Does allocating and zeroing w.visited for every call site add avoidable
O(C * N) overhead in the --fmodret_scan inner loop?

Even when a callee's return value is tested or clobbered right after the
call, calloc() zeroes the entire flow->nr_insns array on each call site,
and on musl hosts large functions incur per-call-site mmap/munmap across
worker threads.  Reusing a per-thread scratch buffer alongside
flow->facts and flow->reach (clearing only touched entries or using a
generation tag) would eliminate the allocator churn and O(C * N) zeroing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213223126.3689=
016-1-alexei.starovoitov@gmail.com?part=3D4
