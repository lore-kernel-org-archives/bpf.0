Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103714;
	b=SOcp2Jh0seM5K91J/nb6XOdqArYFhf/QI0jHaL0gGYULkuYocxY+H5dLK0DsdWqmMGtr
	 +IAHqCvtCZU+GKO7GoSfI91324sWALp6EZFhb0hduW4MVZth6A4DgfpdX9DOjhJCmHyjp
	 ZbPoLoxtP6g79C99Dn6oDW8aFzhG+YmBBSx3mTDi7e4maMumCLiyVXS5/KE5v9HJP/csp
	 VYW9j+thyb0zp7RyFhY5tUgbRk5jAZ63Rm2tuv/r9Qe441ojMZuJxM8auXeDjav7FdhTH
	 wXv4c3QgbNo3e4Z/wxrNDusgzO7aCyUE3ccFqocBvPidtKNuEYMfwwiHJAFNr76nptA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103714;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=mnDX0VNj/LwNiJr2qY3coT+Wlwn0BUbFyl8hWsL77+o=;
	b=iPopl+/W1uc7kV39rJHH1OkxfLa3UMtkq4XuwFlOysJ4rB+Oc4D2Ft0FM0hDWB4VoESU
	 YKWlHbgW+/YcbZT+zw2KSHd7hQo8JAkZOa4Kbitj4MNuBB9v/xWxiZsF3BkhapxsFhx4t
	 ryR2+mA+OTeiC/++w2eh3FZPdFTgXwZwrwwbZtChIpqkGhQosklbi5pOPPvV0c76Vo5+D
	 US5LbIbUwJXsDimq0PDiMmRGUdUiR5cvVCVBnE0udqR3W0uWXguWrlXsnqMsES5kJaldG
	 JJb48IeRdg4z0jyCC7KGmATkz7g2YMsQquwCRdeFa6Idnjh+ZfP6egfjwXlOCkRLEeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GLw/nxxT";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97BB4606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:41:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GLw/nxxT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B58E91F000C1;
	Tue,  1 Dec 2026 05:41:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796103714;
	bh=mnDX0VNj/LwNiJr2qY3coT+Wlwn0BUbFyl8hWsL77+o=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=GLw/nxxTQEU96wctU5TsqqdlgcQcEwCn9RoWoIf8BO78jg7iWW3yVdOwvabCE+2b4
	 BEW/qf39V5PDrRAIWT1AnU4TZHIrbhsYQCYrqsluN6vE/ZTvlvJz2dTIeqiXzYsHBp
	 OupESx+m5vjjQB+su1S9N/zQfWvoQulk0DMF+/T7NzQ0AevbjB9OycKYVgzjF27Bec
	 anxjUJtz1ZjiT+LQKmKquqgNI+eQVTUn5WC6Ru0yE2Lr4CNiGnJTTsNg/phZIR1RM2
	 ZIee3MjYf0HbXU2K84f045TAI5Coalhvq0xBfumzkMoMSZu0HS2yDFNAIWZZ5e4R6L
	 3qO7VLS5bcDrA==
Content-Type: multipart/mixed; boundary="===============8812535650287567604=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <35840dc01cbaef6e40bb07466f0beafc2ab7a3eb31533d3005c6ac55f3c5c176@mail.kernel.org>
In-Reply-To: <bb98568a64183cb6bdc34de618e044630542cb59.1796099737.git.memxor@gmail.com>
References: <bb98568a64183cb6bdc34de618e044630542cb59.1796099737.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 19/73] bpf: Check pointers for NULL in landing pads
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:41:52 +0000 (UTC)

--===============8812535650287567604==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Check pointers for NULL in landing pads

TL;DR: Nit only, no bug found: the rule for which candidate a landing pad uses
is duplicated in ent_is_clobbered() and settle_ent(); suggests a shared helper
so they can't drift apart.

> diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
> --- a/kernel/bpf/pads.c
> +++ b/kernel/bpf/pads.c

[ ... ]

> +/* Is the candidate that settle_ent() is going to take for @ent one of R0-R5? */
> +static bool ent_is_clobbered(const struct bpf_pad_ent *ent)
> +{
> +	int i;
> +
> +	for (i = 0; i < ent->nr_cands[0] && !ent->always && !ent->cand[0][i].null; i++)
> +		;
> +	return i < ent->nr_cands[0] && place_is_caller_saved(&ent->cand[0][i]);
> +}

[ ... ]

>  static int settle_ent(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
>  		      struct bpf_pad_ent *ent)
>  {
>  	struct bpf_pad_place *cand = ent->cand[0];
> +	int i;
>  
> +	for (i = 0; i < ent->nr_cands[0] && !ent->always && !cand[i].null; i++)
> +		;
> +	if (i == ent->nr_cands[0])
> +		return BPF_CONFLICT_NOT_ALWAYS_HELD;
> +	swap(cand[0], cand[i]);

this isn't a bug, but the rule for which candidate the pad uses is written
out twice, once in ent_is_clobbered() and once in settle_ent(), and the
comment on ent_is_clobbered() says it has to predict what settle_ent()
takes.

order_ents() sorts on the ent_is_clobbered() answer, so it only works while
the two loops agree.

Could the two share one small helper that returns the index of the
candidate the pad uses, so order_ents() and settle_ent() cannot drift
apart?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============8812535650287567604==--
