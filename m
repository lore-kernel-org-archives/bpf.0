Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969569;
	b=LI6M94nvkY8zMNDlx19Da1KLxz/s+nTGcbnnp3rF01UMUXxUalhkDIdIlimIuBUbBam6
	 HM4FenQ1RR3ZWTR0sAE9EDK9N3/DUtfnlXU/EhXalelb+zOKttpVSI50lp1nW4Hl4sypi
	 C7PSXacWkAcE60NIH0FYs5IPtCSw1E6XSq3F3zlPV+BqdZv+SpbAob/45/fIQFjSHu5d3
	 4XNYtU3NSVul1lYPuGkliS78uhIo3OvI88IVSMLMbxOF1TwHA2GLx2yf4yoLHWxizhGU9
	 UxfmP2DnEysRAmMlJRoZ0DVmeRIW6aTCIACAgxbGQkS1nCF7VrQ5Sg/xMPO9tQrWOjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969569;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AgRKjrYHR3lsdUFuHzAL356pkQkAcb8Nybwcp/id9ow=;
	b=11OA0soPfk5SLb6SNQZyXd76fHPE7JY3WQULyMzfq5QhLV1AG9rG2KblAdEF3NFHgkdc
	 FFQl2kMju0nGg9yocLvrMxqlJFRpgwR6pQZR+tmz21rHWLUFqTPod2LBI5APSHCenReBV
	 WNWscJezg9GCk63c89rR9UtD2RpV2JX3aKz6zDmoaQxE8+6x2+6YWmksgXum7UcdgepZS
	 c95fPqpMhk8bXmFtL0hYNg8SCBZzAP8G5rsODn5Og23Ynhz7CRMLeXHGtc5DZk6jwYALh
	 WbnT0W+BvTl7ev8Y9/r2HYVI5H4vs30H682HjizcwmWJ7lulS9zoxmGWxniH8ZPWdHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bT2BM/0u";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BEA7606A698
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 06:12:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bT2BM/0u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D368A1F0093B;
	Fri, 11 Dec 2026 06:12:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796969568;
	bh=AgRKjrYHR3lsdUFuHzAL356pkQkAcb8Nybwcp/id9ow=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=bT2BM/0uP7BntgnCiXoqKvKcn06LtPPu8pFA/tza59ehP/HeSgRTuIN0V0bnr78CT
	 gsHAv8IyDVpH0zJk0rWyz/PYl39zgDlMhy+Y/l5rROPwTDdfIP6DpL1vy/ov/Xzeb2
	 cMt3gU9hOSC2nCgRVuqCjqhvz0mbW5hf/bMRlzf8ztKGs6UZ3f8XxIQhnb4VAiEdKy
	 qBow186UqqXy3ZovJjBxoyHZS90er9niqEAFENYjJXCeFMhiL7ojSJGjnCWsEL29h7
	 Oyi3xG69Nd0QoEgupHQlTBTAziKCRjgSdQF2jGhlDKtNW0f2xYYsJ0j1nJE9Hmns4p
	 YjJn4E59cfblg==
Message-ID: <sashiko-outbox-262638@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v1 12/12] bpf: Let a landing pad make 64
 releases
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <1dece004eb013f52a057998f1388c53ea2adeed9.1796968068.git.memxor@gmail.com>
References: <cover.1796968068.git.memxor@gmail.com>
 <1dece004eb013f52a057998f1388c53ea2adeed9.1796968068.git.memxor@gmail.com>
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
Date: Fri, 11 Dec 2026 06:12:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: uncharged O(N^2) loops in visit_refs() and unguarded
  scan in put_before()
--

commit 47b94a5e053145b1a5d36fab4aa9a5090cde73fd
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

bpf: Let a landing pad make 64 releases

This commit raises the maximum number of releases per landing pad
(BPF_PAD_MAX_ENTS) from 8 to 64, moves the ordering bitmap into
struct bpf_pad_ent, dynamically grows plan->ents, and optimizes
order_ents().

> diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
> index 59759bb75b8f0..4ed9cd9c46afc 100644
> --- a/kernel/bpf/pads.c
> +++ b/kernel/bpf/pads.c

[ ... ]

> @@ -1185,13 +1188,15 @@ static struct bpf_pad_ent *add_ent(struct bpf_pad=
_plan *plan, const struct bpf_p
>   */
>  static bool put_before(struct bpf_pad_plan *plan, int a, int b)
>  {
> +	struct bpf_pad_ent *ents =3D plan->ents;
>  	int i;
> =20
> -	if (plan->before[b] & BIT(a))
> +	BUILD_BUG_ON(BPF_PAD_MAX_ENTS > BITS_PER_TYPE(ents->before));
> +	if (ents[b].before & BIT_ULL(a))
>  		return false;
>  	for (i =3D 0; i < plan->nr_ents; i++)
> -		if (i =3D=3D a || (plan->before[i] & BIT(a)))
> -			plan->before[i] |=3D BIT(b) | plan->before[b];
> +		if (i =3D=3D a || (ents[i].before & BIT_ULL(a)))
> +			ents[i].before |=3D BIT_ULL(b) | ents[b].before;
>  	return true;
>  }

[Severity: Medium]
Should put_before() return early when (ents[a].before & BIT_ULL(b)) is
already set, and should bpf_pad_visit() or visit_refs() charge env->cost
with bpf_add_cost()?

put_before() maintains transitive closure, so when ents[a].before already
has bit b set, the loop is a no-op.  With before inside 128-byte
struct bpf_pad_ent and BPF_PAD_MAX_ENTS at 64, a repeat state visit holding
64 locks runs up to 4,032 strided reads and redundant writes.

Raising BPF_PAD_MAX_ENTS to 64 also scales the O(N^2) loops in visit_refs()
by 64x on every state visit via check_arena_site() or unwind_frame().
Beyond the two-pass held_ent()/match_ent() and lock-ordering loops, it runs
an unconditional nr_ents * nr_ents child-ref loop (up to 4,096 iterations).

Neither bpf_pad_visit() nor visit_refs() calls bpf_add_cost().  An arena
access or unwind site holding 64 resources pays only BPF_COST_INSN (128)
while doing thousands of scan steps per visit, undercharging env->cost and
degrading verification latency.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796968068.gi=
t.memxor@gmail.com?part=3D12
