Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103731;
	b=PBtrtlmEX6NfvQWMitkTQvnlaibI1ud1BhumnobYwFO78dogUWSXC0FgTYRhEr2rYVeH
	 G2Xe2tQSZOrAwUz5a1MZHlVQ+Y4Xxeg3Bg0G3NTTh/e2QT0N2X2jLcU3Msi9gwQc7gtpV
	 Wpp/XyXeZaOpgi2wnQXuPlUwsg0VE+dj+U7soR5KqpYy0O7E/379Eemqe4Bc3xutVKvf0
	 Yhno27FnHJWmmOTIeFoJDXSUvZI89Q9oYo18IxeCMJxINpyYXTQKsl6BYYZWKxCM2NswF
	 4aCDTz7+5QhRvCUEJcZQBjdSeXNyJoUmFLsGSohaRWNiglh9KjvR4F1wAfmJyzpG4qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103731;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=8BT+8uZAtO8e9B1FEeHjPRXGtbDBzb6fmZzRAY/Fsh4=;
	b=jUaEMS7a6n86B5pmioAsODktTI9VhrmxRthsasu0vwJPlWlYW1K4wkKZcE2I6NLslQCm
	 WbikFt/Vv+Ou1dsRXKcQQRXlTBdfQpy2qzBmNmtEVze8dgcuVqFyXUiU0nkjDXToaCSb6
	 L6jhzxneoeWl408ERiAtslZhYEjvMb3c/sI0/5lCrWo7/0vr4TXNMbdU8raE3q995Ep5L
	 nGlaN5/QMK19D4i78h8dZMzZr0O1P0cxzt+Py+GOkEKZVwFt7P4bKWb+8EEECnnlaWyMo
	 UeBD6A3xYZ4qJCP/Z3UysdZBegCOIWwi2CVe/HN/P8Ym/j2p2Y8hRgcgtyO1HULnZhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LEmK6l/W";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00BEE606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:42:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEmK6l/W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 617CA1F000C1;
	Tue,  1 Dec 2026 05:42:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796103730;
	bh=8BT+8uZAtO8e9B1FEeHjPRXGtbDBzb6fmZzRAY/Fsh4=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=LEmK6l/WB/824mbKdPNMk/6n8zCwH0xyiPsNpaI+bWwBQY1xL6wGrziZNq30blQ3z
	 gaLdnquxupeeJC8CG8p0fVDOH/rOixIWerwaKeApGciRMPZULDzZG69WBY4MqFEq1p
	 bPGEo2Bp7eefwtcWQpe5Lc7IO+w9nw440w7ma78kkZ2Ax0zRQiY9myo+vwA7gzDzCW
	 gsK5emt+iUy3lu9PSehh9LkXaHki/7CnSi80gzlL71Vn11FcSk2crpPQx3f2+zMOa/
	 /kdXnJNOg+ihsfYzbZ+EdZXkLVOC/XGBeuwqGqC4T4ck+YsKBQGAFbPjjIDimeDa97
	 fPkDUS4ljhkrw==
Content-Type: multipart/mixed; boundary="===============6965967205656628671=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <8b028e9a18ce811bb4f3f2384d7c844704ca1488049faa747376df2a3dd68f94@mail.kernel.org>
In-Reply-To: <89473c9bc0bb2af9568d1a2bc5a5d964c1a80d7d.1796099738.git.memxor@gmail.com>
References: <89473c9bc0bb2af9568d1a2bc5a5d964c1a80d7d.1796099738.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 66/73] bpf: Let the entry of a cleanup pad save the pointers of the frame
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:42:09 +0000 (UTC)

--===============6965967205656628671==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Let the entry of a cleanup pad save the pointers of the frame

TL;DR:
- Possible program rejection: extra save words may exhaust stack room, with no
  fallback
- An entry that saves nothing may still claim a save word, so a program can be
  rejected depending on entry order
- Level 2 log may report saves that are not emitted

> diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
> --- a/kernel/bpf/pads.c
> +++ b/kernel/bpf/pads.c

[ ... ]

> +		if (!ent->nr_cands[0])
> +			continue;
> +		ent->word = j + 1;
> +		save = &sub->saves[j];
> +		if (!save->set)
> +			*save = (struct bpf_pad_save){ .release = ent->release,
> +						       .obj_type = ent->obj_type, .set = true };
> +		if (!ent_is_saved_kind(sub, j, ent))
> +			return BPF_CONFLICT_SAVES_DIFFER;

An entry that ends up saving nothing still claims the kind of each save
word here.

bpf_pad_enter() calls visit_saves() even when entry_saves_nothing is set,
and visit_saves() fills sub->saves[j] from the first state before it finds
out that the states disagree. That entry then stores 0 into every word, but
its claim stays in sub->saves[] for the rest of the pass and in every
repeated pass.

Say function f has two entries, E1 and E2. E1's states disagree (a task in
R6 on one path, in R7 on another), so E1 saves nothing and its cleanup pad
releases the task itself. E2 holds a socket at position 0 and needs it
saved. If E1 is visited first, sub->saves[0] gets the task kind, E2 then
gets BPF_CONFLICT_SAVES_DIFFER from ent_is_saved_kind() and saves nothing,
and the remainder of E2 has no location for the socket, so the program is
rejected. Visited in the other order, the program loads.

The commit message says an entry saves nothing if "a word would get a
second kind of object", but here no frame ever stores the first kind in that
word.

Should sub->saves[] be claimed only when the entry actually saves, that is
when entry_saves_nothing is clear?

[ ... ]

> @@ -3465,8 +3764,15 @@ static void print_plan(struct bpf_verifier_env *env, int i, const struct bpf_pad
>
>  	/* no generated pad: the entry of a cleanup pad */
>  	if (plan->kind == BPF_SITE_CANCEL_ENTRY) {
> -		verbose(env, "landing pad of the program behind the call at %d: the kernel enters it\n",
> +		verbose(env, "landing pad of the program behind the call at %d: the kernel enters it",
>  			i);
> +		for (j = 0; j < plan->nr_ents; j++) {
> +			if (!plan->ents[j].nr_cands[0])
> +				continue;
> +			verbose(env, ", saves ");
> +			print_ent(env, &plan->ents[j]);
> +		}
> +		verbose(env, "\n");
>  		return;
>  	}

This isn't a bug in the verifier result, but the level 2 log can report
saves that the emitted entry does not make.

print_plan() prints ", saves <ent>" for every ent with a candidate, while
the emission and the word count use saved_ent(), which returns NULL for
every word when the function has hidden slots for references:

	if (sub->slots & BIT(BPF_PAD_GROUP_REFS))
		return NULL;

In that case take_cancelled_words() computes save_words = 0 and
bpf_pad_cancel_entry_insns() emits no save stores, yet the log still says
for example "the kernel enters it, saves ref@M(r6)".  The same text can
appear in front of a rejection in bpf_pad_log().

Would it be better to print only the ents for which saved_ent() returns
non-NULL?

[ ... ]

> @@ -3831,19 +4148,95 @@ static int take_value_word(struct bpf_verifier_env *env, struct bpf_subprog_info
>   */
>  static int take_cancelled_words(struct bpf_verifier_env *env, struct bpf_subprog_info *sub)
>  {

[ ... ]

> +	for (i = sub->start; i < sub[1].start; i++) {
> +		plan = bpf_pad_plan(&aux[i], BPF_SITE_CANCEL_ENTRY);
> +		for (j = 0; plan && j < BPF_PAD_MAX_SAVES; j++)
> +			if (saved_ent(sub, plan, j))
> +				words = max(words, j + 1);
> +	}
> +	sub->hidden_words += 1 + words;
>  	err = bpf_hidden_slots_fit(env);
>  	if (err <= 0) {
> -		sub->hidden_words--;
> +		sub->hidden_words -= 1 + words;
>  		return err ?: 1;
>  	}

Can this reject a program that loaded before this commit?

visit_saves() gives a save word to every pointer that the frame holds in
R6-R9 or in a live stack slot at a cancellable call.  It runs at the entry,
before the cleanup pad is explored, so it cannot know whether the pad
releases the object itself. Here "words" is the highest word any entry
record uses, not the highest word a pad actually reads.

Take a function whose cleanup pad releases a task held in R6 by itself
(r1 = r6; call bpf_task_release; unwind_exit), so nothing is held at
unwind_exit. Before this commit only the "cancelled" word was taken (plus
the value word with bpf_throw()); now one more word is reserved that the
remainder never reads.  If the call chain is within 8 bytes of the stack
limit or of a rounding boundary, bpf_hidden_slots_fit() fails, and
take_cleanup_pad_words() rejects the program with "no room in the stack for
the hidden words of func#%d" (-EINVAL).

There is no retry with an entry that saves nothing: settle_entries() has
that fallback for BPF_CONFLICT_SAVES_DIFFER and BPF_CONFLICT_TOO_MUCH, but
not for lack of stack room.  The commit message says a function "pays in
stack only: 8 bytes per save word", but not that this can turn an accepted
program into a rejected one.

Could the words be counted only up to the highest one that a pad of a
cancelled frame reads, or could the entry fall back to saving nothing when
the words do not fit?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============6965967205656628671==--
