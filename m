Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796684072;
	b=bpGPFmcHJTM+HWWJNjrUnhgDLrz9s0DlGhUbb3+UMduD2IlN8H1+YgkeJqSBSSJCAUMg
	 0//qfL2EVduCgjfNYeJ+4lLk596efkJ74FBvbKPign06tM0W9VhJaP0hJQSh2S4xZqF7J
	 d1NRBF0UlkF7EbBsZlWmnc+wIIOPZcy7w9WvP60ZOYYsP93sp4mF8MjAYcdOwQU0pcoqf
	 rTgckUf438AVXsCHxNABBoQ/3ik4KUZw/LAlJCQbom8ivSbAFYQEK9/GPAvEi+5bAef/V
	 UEoSfsvWp4Iz+KQTRACDg7ti9jOBU4DPZuG90oR9NoL7gsgg8Ps0KT7eEx0r1eoGtzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=StnEajOayiEvPrGlO+IUXIheJwi7kfs4o+/oCZREBKc=;
	b=TnWyfWBvD+cQf8R6l3reDFpRIuVoSks26bF6FN5XTIC0rCxmUtQhsL0QAiB6JtBc+cAj
	 mKF+CWVu9ptiHC7Snty9irt5GopNLzWxJ6YkWs7byd+SOkHAaaBPlRK6X8HdkbHfug9Rf
	 3xpfvg5IVvm+WpJiV4Dox4iolFcBwJpR5X/hM4LHyslusUwAnkZZCX4exYENkMBsP/qBC
	 1hOzJRpceW0Pe6PA650ypbCHkKQB87jpEJupNPpKUdGo2V91EFBifoIUs20mKIa+Dhxfh
	 w+cMSAR+OHVmggoWouasj0Rrqb5zz/yyNmxt75OEEktLIHpu7bf+ZbCiylPexiw2fLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SPkk/OeV";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF80606A32F
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 22:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBF80606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SPkk/OeV
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-48ed188ee81so1926531fac.1
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 14:54:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796684071; cv=none;
        d=google.com; s=arc-20260327;
        b=HNvX9dcZLleTsP2ekLpiL98RPSUU0a8AnHDmKBjs86hNWYo4E9FjgA3YXJCMZ+5fQU
         GoJAsLXxCE50oSbRzjiHE4JLS9nnQ6v7NN1GCU4c73iQZm344BTg2R7t0nYHWc01+xVV
         jInMbS+a2vJkhrwbGtAyZ24IRlh0x32kyGbsyF1J77i/VzfEAqkGCePR5L1dR4r02XTH
         oCTYGeGG0D4UTPM9x2dAu/cB6apBo+F+oF6jl0cJpq3AbMXf5y1gXPHhGyFNbYzzacmA
         WM5efO24XOdUu1SeOldofG6gIrG1vqRFTXHLpRCNTqnUDk+LOY3e0wT8I8bbjkBj1bqF
         FYjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=StnEajOayiEvPrGlO+IUXIheJwi7kfs4o+/oCZREBKc=;
        fh=Cs9R4J0A5TMeqXH/VrUysOyVUDPKdEVx5T1nvMF5XOc=;
        b=laqS9skqm2nSy+MjZBeEKy5FbOmW4xHd7nFwuQTWITbbbHQILbx9SsN546o7LUYCAr
         9mzBxnhI9VyjpFSGWp9cH3KQWaxl6qQ3/jrD7VbE7EIEF4L/sOnlS7T0cUhlqlmeJS0j
         h1GSx8DCJfV11vNzESa+kcaKGVXuNJ9uuRCGgQyZul8q/byD+vkstNrLg3VBGzl1N8/U
         rxTMEnP5iBp9HNoxt0H04A2sc/B/W3K03EtBB7/Q+sQGP+nKo+3FSpBjFGLHvuuz2SQm
         OwGeMQzFBG8gghHOihHP5jENbr5AqMMMDiud2JEI8hCT6Cz2dzQTdBOH8v9sBrsbSk6Y
         HnCA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796684071; x=1797288871; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=StnEajOayiEvPrGlO+IUXIheJwi7kfs4o+/oCZREBKc=;
        b=SPkk/OeVrCI9OTa4QVCPPW0wDzBGyRNFSlvqlI2nEMmX1iPNc7kxx2fM5IcWnLy2Zt
         +B2oVdphzS1wqCJqdAdsr7PPy0HApQiipktg5EUyPhoeJn0TpAFyqN3UXjaPPjiEuNNf
         h4Nbz9T/UXCxFHaakdVI1HBH4/WJHZiBEbfZbDCvApnjIorA087zsCTaAVzv4mvytz2/
         CMMViL2ApVmz0UoKiPgqtPBq2LAD6NSZc14gQSUG6teM+xCriG/Rvf3xq39Hc0753R3r
         Cdk/npYponkXZAzcuuGZ1yzBKgKrJc4RoKckUAdW7Je5Achxkf/liHe6SPsSdro8BRML
         q6AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796684071; x=1797288871;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=StnEajOayiEvPrGlO+IUXIheJwi7kfs4o+/oCZREBKc=;
        b=oYPytpQR0mAn6EAYoCMeMuyZxM+wIW6Nj1VhWp3+Wgo7M4DjZ7uP+qQmz9U7841czG
         xiktzJT27om2sjkUy6Dxemr9uQGyoZjGLSkxtAETtLWNQRCLFEkiOKixm6neIsU/Y9TD
         DQCCB7m4zVsoHcVyhs51Rx6Ss+mrMXMLb+Jbt4hJ3Ub8caiqlwNrOMz6l764AzdKMKNq
         Umc1dPi/d43IT3kYa7ij1boFTJ27vsrwT3v8Fim2oUtLSN9/rGiSHmRhz7uHz0XeRl/Z
         5/CT6mzQHDt8hlz4S6z1Q/MvRc+Wvzc9cuglnf4Kf+F4Ynai1jOenanHCbr42yoWqtQu
         o+eg==
X-Gm-Message-State: APuU4Z8GoVLujX9WsgXiYzPXpnC8NLPz2n01xhQ9dwbg3rNUsrQXbixj
	uo40S8Qh87wRVpJLgb8XCigwVeF1NUQhXTXNh1SSuVyZChwV+A0ox8Izf9H30fUOj1yR2p1zeQF
	q9hYEibPswG6Se/30OAbvPYerA22miyE=
X-Gm-Gg: AZFdTZfxvP22BHfjqVmKE/4HHSFDquXew7Hh7besaW4PEoW57dc1LdzxvRBkAEWbVlQ
	t+vDn9V2kiVY1SCoMMPNxogeLeygnwJdVJHkGKvxWMp3m11ANcVwg/yL+KXoMq989pLiVgk1a4l
	WgVFX8+gw1wGCm/je7Ec+QgorTao77jf/pxPaxpnPlsC8yFNFqD7H7VHb5hvNGbdrYSQ8ftzQFX
	wq23Fj4mRUFhaSsBsX0hKg3iv2WOVPJ21H/p8hdpY+CiG2TLrs30jqI9VDNqNWJhqA6Tm9D0TtY
	MkcV9z6H+QefLXVNV8QaX0O9vYVXSPZoDL71wk8k4zej1jyhn4PTXoRS5qihBpz+fUlSJWp0UCJ
	2tPZlDNLDBf7+prJj4U+X7Hq5hlLxEj04/qC2oawLRxaJZ9b618d6Z00V9nTS2+f54RKV
X-Received: by 2002:a05:6808:320d:b0:53a:9d3c:caad with SMTP id
 5614622812f47-57f207bc00cmr11383882b6e.25.1796684070836; Mon, 07 Dec 2026
 14:54:30 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207212227.1207691-3-priya13swarn@gmail.com> <7d9d9c4cdaa2a43d5762908fb31f508a34ab91e4f5aa6e7c64a1989b240b05ae@mail.kernel.org>
In-Reply-To: <7d9d9c4cdaa2a43d5762908fb31f508a34ab91e4f5aa6e7c64a1989b240b05ae@mail.kernel.org>
From: Swarn Priya <priya13swarn@gmail.com>
Date: Mon, 7 Dec 2026 14:54:18 -0800
X-Gm-Features: Aa3M54ogtoBoRxMii0ra7GNTLc0i3WcKrhj9kcGBnN8O5sPYhMV9cvF9lX-vGzE
Message-ID: <CALwH25TAC0T-rkOJT=hgQQ6Vpds0qGTSe8dFx+-y5nZ78AG1Rw@mail.gmail.com>
Subject: Re: [RFC PATCH bpf-next 2/4] bpf: Track 4-byte spills into the half
 of a slot closer to FP
To: bot+bpf-ci@kernel.org
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net, 
	andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org, 
	emil@etsalapatis.com, ihor.solodrai@linux.dev, john.fastabend@gmail.com, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, martin.lau@kernel.org, 
	mason@kernel.org
Content-Type: text/plain; charset="UTF-8"

> TL;DR:
> - Turning the slot into an 8-byte spill may break get_max_map_key(), so array
>   map lookups without NULL check could be rejected
> - Narrow-fill zero detection and the other half's equation are also lost,
>   possibly rejecting previously loading programs

Thanks for both reviews. They are right on all six points. I checked
each one against the code and none of them is a safety issue, but
several
reject programs that load today:

- get_max_map_key() no longer elides the NULL check for a 4-byte array
key in either half of the slot;
- 1- and 2-byte reads of a zero high half are no longer 0;
- the equation of the half farther from FP is lost;
- a helper or subprog writing the half closer to FP scrubs the other half;
- a join or a widening of the slot, or a dead high half, loses the
  bounds of the low half.

They have a common cause: patch 2 packs two independent 32-bit
variables into one 64-bit spilled_ptr. Joins, widening, equations, map
keys and
helper writes all treat a spill as one value, so each of them would
need half-aware code, and widening the counter in one half would still
wipe the other half.

Before a v2, I would like to ask about the design. A slot that holds
two 4-byte spills, each with its own bpf_reg_state (or a second scalar
for the half closer to FP), would keep each half's bounds, zeroes and
equation, and joins and widening would apply to each half. Would such
a
change to the stack state be acceptable, or would you rather not track
this layout at all?

Patch 1 (a 4-byte fill of the high half of an 8-byte scalar spill)
does not depend on the rest and is not affected by these findings. I
can send it on its own if it is useful.

Please drop patches 2-4 for now.

Thanks,
Swarn
