Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749683;
	b=uEb2MOWNW7FxgVyRp+3cpHOU5EK4h+c8sv/TBHHBwYNHyqjPJ4Xlwofulch2CmRY4jCw
	 M7dxZ2qd0hLbXJIQS2j1fsDpixOtCNKRq+pH/Yx8x6CW8I0W0t6cvjNQN0kp1u3kQoD0g
	 n2Xfe6TmGA4lEH72fo/EzSqoesryuMBSze4h11tIzk94mO5U4s1OB4F8QU5ypOQNeCkT0
	 wAy6Z0Xpvh0/9PI3GD/LOa1oOkkieNEMiCjVpP47KxBueF3ZfR6QSaPjWDiZqJ8YsYWv3
	 p1JLfho6ozc+R7sV8XbWdQP/fAX+BVynoc3lMLwEgSTSE+oP45nmJqRYyr2E8BBL4Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3+/uexvLVpaeqd3JArycgm7X7CO5eS53NkGxAQXBxuQ=;
	b=LQxibKibJOWOHKCr3WQ6wxpUg7mP7Ixw3OPIWkZx/RdPZ7ai2yXhjEDOpVwVcVNaeFUS
	 Qb9lbwZSf3Rk0mcmdZFqA1J4mHjl1jyhylobwq7wnDy/xKiRrj3Yw9XFRGHKMOxbq4OBr
	 NMmBCgaT7HSLGT0TH8ddyPwIPdFGhsE6fl6BUEao3kOXEy6K07RYQTLdaM0G9i3YyoKsv
	 SQHpgNq42CioB4/XtMwjBIdF618FDFWPruF/NImytsCg5qjf3kfUu+WAlmc47AnfEfAVr
	 UG0iIqywslnQdE1GFUX5iYfadVz3blDzwAd+FeJ3yFXZ2JmLN3mhjRdUkOvwREYYPLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qzEBe8E6;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6DEE606A33A
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 17:08:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6DEE606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qzEBe8E6
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce16b3e3f93so172917a12.2
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 09:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749682; x=1797354482; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3+/uexvLVpaeqd3JArycgm7X7CO5eS53NkGxAQXBxuQ=;
        b=qzEBe8E6PafAPC33Mu8aupIN+nANpkgb+yaaSAllUNy8sfp1lD9SXRU0dKOKdIsKMR
         dLhzcT01F0u7J/Ioi4d2dkzmvhjHTEmdmw6xBTZnBPvIsgEQ/POfJ4y4KWrHh2qMHrAT
         wPaykws74ui78T9rcPGMlHy8sKxE6ZPVTrxODQmmhU9+BsdHNTsnoTStzkeo3+0pTiB8
         SolDLta393REVRd2Tyi2htSGkj3tlC9xR9YJXGgZCD4rpOFEMlYGIUy9dxVsIN6FW2sx
         vezUI/vNVUaVMKfeqifCLVPp3MNIY8jMkmeeIUh95S0k9kAuRr4VDvO89/JFtHi2T5HI
         LuRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749682; x=1797354482;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3+/uexvLVpaeqd3JArycgm7X7CO5eS53NkGxAQXBxuQ=;
        b=2uCvSv/P7vmFYxLX5832UVoBrfsPXvrBHfo91rRNQbBwnCTOGVmpoPuucpw51KPIQT
         B0zZ2I5WynncwvcUofXl743DNE3uYaMbKvywyHVNE9b2K27Bq2BheDciVhGc40zTgV8E
         5/jKMjinvQz1l1kJhJxcAOPlw7BlQepDBG61sGI0kbrm/gYc1wG+DTHAjurLaMDP3cXt
         68kxz/Qwu0B7XZYyL/lSgP1Lzk2Tui/bFcFNv4IpEkBt3C6+jd+G5woklmi9QIxpV6Lj
         FQQ98Ih4Or7GxSngVfQ7AYWPraQkYUzY6k0pG0LCEkzZZ2LkK0vQIiAKCFSpEIxzGOra
         4CsQ==
X-Gm-Message-State: AB4q+uF/aCCru3gKYJ3O1S0aQlxwWWst7MasszHRL+Vk1CGtPYqMVubY
	LA0B2399zz5ANy0kGF6uqNpR6aBdbKMMhgEl5NXkRIkWHzA2/Lk+pThP
X-Gm-Gg: AZFdTZeQiI/q19QTTFALiFJq76DnNYTHX42V4ssLmNKfZJ9A6QEovidPAPNpb/GHYiR
	Yqm2lKstNpsNCr0p47oWaWr0UsgWvuU3aaegwoHE45poJRCMUCeRbii9lK01qn7EJRYj7bwv6xC
	1riRNXEWzv/ABZtNi+roVfpU9yz76SBHugEQNAjLIK205whbTaDa2uB9WO8JdsX+b9+24lOrEx9
	ICvKT6/UDCnViPwsDbJrPQTJ/AsYGUSbBFB5P7uixcQVQnxUuZHpV1z07TXyGArtmQBRgxQuLI8
	uetmME8ezZwkqDU0EY1zM3XSrYRjbYBKAwwshnMgXUEBQTNi9nMSKcTe5U0H6cDfPajLKfzwk0D
	Szjw34K0JFHcdG4v1BV8uNe8WzJX85BHra939uaOaozu4WGiV7C4wLFvbj53uvG4d34emmxxIsl
	Ay672S9tQVdK10A2RLjEpz4Ek1H8w5sPLh5u1FM0otBQ+lP28Vk/v0BOKZWtiX1Zv8w8ZzvjKjJ
	ww3JSw3Xkmo3LK4GzOgCOQjLCYvxAi3WWNL0NeGGxtR16ChIgXCz3ZdUDdfDiO3HD838xDGUksQ
	+gk4ejSP1vchlvSpYuJADMRL3q97EwrJgVCfKYOlSJDZVvPJS8jOrgJYRb53y0xa4YbnmEvshN0
	QZqkPTeXCEUPAQRuV5kEgTdKdgFTKiINewmg=
X-Received: by 2002:a17:90b:4a05:b0:3b3:cab4:5060 with SMTP id 98e67ed59e1d1-3b86f6ce76fmr158653a91.17.1796749681753;
        Tue, 08 Dec 2026 09:08:01 -0800 (PST)
Received: from localhost ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdf4e21sm5176525a91.17.2026.12.08.09.08.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 09:08:01 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 17:08:00 +0000
Message-Id: <DNFILSFIJVI7.2YSA9OX3H05J3@gmail.com>
To: =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>,
 "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa"
 <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "John Fastabend"
 <john.fastabend@gmail.com>
Cc: <bpf@vger.kernel.org>
Subject: Re: [PATCH bpf-next v6 3/6] libbpf: Call bpf_object_prepare_token()
 when setting attach target
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <20261208-bpf-relax-get-next-id-v6-3-e021465980af@toke.dk>
References: <20261208-bpf-relax-get-next-id-v6-0-e021465980af@toke.dk> <20261208-bpf-relax-get-next-id-v6-3-e021465980af@toke.dk>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 08, 2026 at 05:59 AM Toke Høiland-Jørgensen <toke@toke.dk> wrote:
> To avoid the move re-instating the token fd into a generated loader,
> clear the token fd in bpf_object__gen_loader() if it has been set.

v5 leftovers? Nothing moves in v6.
The hunk in bpf_object__gen_loader() matters in one case only:
bpf_program__set_attach_target() runs before bpf_object__gen_loader().

> +	err = bpf_object_prepare_token(prog->obj);
> +	if (err)
> +		return err;

This should be
	return libbpf_err(err);

Other these minor nits the series look good to me.
Ack.

I'm assuming Andrii will take another look and land.

