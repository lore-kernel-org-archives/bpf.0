Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796250924;
	b=ya4rjHaeidNVRr9WsmooKvKctWV9M9lxieVoF4jfZjOCFmtHAR8VgTZzkY+4SWkqEkoQ
	 If3HNsZINqZFJUGHULH6Eo7157bMdcFO1Dufc44KLA1WBN59kLLDFLGoDHKVfKhU5Qs0E
	 hv41XyCaGO1QcyMBqCQA8TnEXXJT5Y4Ah8Y8fzYZ55u2fHmYwFlakkCrCe8AK1OjSKuoX
	 +x87dPtZPdbQ0/bxS73BqQRQhIX1PMECADqJWpP0C6Mulm2fNp040sdO9uLr4819kerYl
	 dGD1XpF6d9KDazYnLGqpK1U/HpZ5F6ThwccEnLGWPEf6Roz6uwq2rx4C6vDygMdGGtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796250924;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=TsySkbOktDo/4KZElgyBgAUf20A3hPE4VWjHnCtuPwI=;
	b=EGpnQ27McuABTVAYzy7Blbl8aW99uf3OazcKYTz5/papN/9c6PifZzyooka531KEzx3K
	 LW13v+diKHsnDeqLifVOiI16KAuI/lca4TCDyb4lph8iPRMTmvTCR3Oxg7tI5o+NGjS1k
	 NlCx2n1elWDEZZecnJ8BYUddOvDuJ479PoSzaJ4NJH+/AAdW0SPnxuAkQZJzpCXrQCE7+
	 m7JMAfMXaE+XjYCwBjlGEEOOmMa8R1a+ePh7rm+I95XJ7HKR2VHlbqeRzsYj79LSLK3eP
	 XoIJlxv2kajZFNolCjaF4iYFfSce3O5nb636BBVFqgVZQYJdM/fKrheG636vcRfiYQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AUNUFXK7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A803606A322
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 22:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AUNUFXK7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BCC61F000C1;
	Wed,  2 Dec 2026 22:35:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796250923;
	bh=TsySkbOktDo/4KZElgyBgAUf20A3hPE4VWjHnCtuPwI=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=AUNUFXK7U6DDUOoSXS0PAXQwsuWYfVfk5QEnBgokB5n4paLFiFqAcv2mz2HmHzG9g
	 PjRjuTY7CG98Sv1VJYELd4Jz4vJ1AmOpSkcGU/feWhvflnvHkT1xYACHQ5soWj7BSp
	 A1Akyre92cpFP/E8x/7LOvJuoo1+A51G9u9qwAfMnuEyXc2X+OpZSnwYpxxRNU7KH3
	 kUeL/16VMUPo3+DBwzJV1+VKRV1stDVY6bI1SG4DnAzbWgqjwbGOz6Gd5vGX4j1WTA
	 +pcVKewbOriABQPxTdpFo4DuqlOU2TBryhLpuUnZYzJv0gkAkO93pRK9tZws8RH26O
	 WXnxSpP+SM/oQ==
Content-Type: multipart/mixed; boundary="===============4572119434761169152=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <18cad2ecb0e4594d0464b5168b1317b1d0d71f3eeed68fdf72190a69ec83309d@mail.kernel.org>
In-Reply-To: <20261202212743.647706-3-alexei.starovoitov@gmail.com>
References: <20261202212743.647706-3-alexei.starovoitov@gmail.com>
Subject: Re: [PATCH v2 bpf-next 2/7] bpf: Check many main programs in one set of insns
From: bot+bpf-ci@kernel.org
To: alexei.starovoitov@gmail.com,bpf@vger.kernel.org
Cc: daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed,  2 Dec 2026 22:35:22 +0000 (UTC)

--===============4572119434761169152==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Check many main programs in one set of insns

TL;DR: Possible wrong behaviour in verifier.c: a restarted verifier pass may
leave a stale no_guard_edges bit, so check_proven_mains() could reject a valid
multi-main load with -EINVAL, though the same program loads with one main.

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c

[ ... ]

> @@ -22327,8 +22447,10 @@ static int check_loop_guard(struct bpf_verifier_env *env)
>  	if (!aux->guard_place || cur_func(env)->callback_depth)
>  		return 0;
>  	loop = env->insn_aux_data[bpf_loop_at_index(env, env->insn_idx)].loop;
> -	if (loop->rt_bounded)
> +	if (loop->rt_bounded) {
> +		loop->this_pass.no_guard_edges = true;
>  		return 0;
> +	}

Can a single main program be rejected here with "loop at insn %d needs
may_goto for some programs only" because of a pass that was restarted?

rt_bounded is an assumption for the whole pass.  iter_stops_loops() ->
bpf_flow_next_is_no_bound() can find out mid-pass that it is wrong and set
env->restart, while the pass carries on.  If that pass has no error,
check_pass() returns 0 because pass_needs_restart() is true, and
do_check_all() does:

    } else if (!ret) {
        bpf_flow_note_guards(env);
        if (pass_needs_restart(env)) {
            env->pass_again = true;
            continue;
        }

bpf_flow_note_guards() ORs this_pass.no_guard_edges into
insn_aux_data[h].no_guard_edges before the restart is decided, and nothing
clears that bit afterwards.  The snapshot only covers insn_aux_data[].fixups.

In the next pass bpf_flow_new_pass() recomputes rt_bounded as false.  If the
loop has no trip count (always the case without CAP_PERFMON),
flow_check_trip_counts() -> bpf_flow_needs_guard() sets needs_guard, and
bpf_flow_note_guards() ORs it into insn_aux_data[h].needs_guard.  Then
check_proven_mains() sees:

    if (aux[i].needs_guard && aux[i].no_guard_edges)

and fails the load with -EINVAL.

The pattern in the iter_stops_loops() comment triggers it, for example
while (v->x) { bpf_for(i, 0, 10) ...; }.  With main_cnt == 1 the same
program loads, because check_proven_mains() is not called.  The pass that
set the bit was restarted and the final pass took the may_goto edges, so no
main program was proven without the guard.

The same applies to the guards_late restart and the pre-existing
no_guard_edges assignment in guess_loop_guard().

Should bpf_flow_note_guards() only note passes that are not restarted, or
should the per-pass bits be kept apart until the last pass of the main
program?

[ ... ]


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46979206999
--===============4572119434761169152==--
