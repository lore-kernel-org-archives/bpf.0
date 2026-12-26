Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326422;
	b=peZPt68mgYWCZShrY5+rxXcAw9RRHEYOioylUxIvliq6OLH1Q77r3oFqkq2tUi/nT/G4
	 LBUsX1sGKVKiDarwXRcdUBgWHwXVlUCTeS1nv/PkV0SNzc2k0a+pjrtqfhGsw89raIBB1
	 JF39kd7LkSpTykLfln4EH4YRDLFGusJ4ah4zSb+wIkHlpvIwu4aKcsp/N/wcYOm7JtMu2
	 NM0009djoPQxEjBB2FxcMsU2/yFAPNmlFPJED4C1aEB4hH4NF2fjkpUUscmQMdGbwntFI
	 JZkAsDo1O2UuGe3YyiiqmpO99aUufA9ftnfCIfJWcRRlt5+vdAJuFeOdX79uTZ2qRkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZcVhjAsr9R/21+H4jSWtIR+H3V47gEKEwRzBrhY0DlM=;
	b=Jgtyzoj8Rq6aizjNEY6BW7JHAqfsMVTUS6phdHLNlEh6ygLMefA13EEEVEMAU04JgZrB
	 XpAC27W5HqsMZSgN3nv5JuUtiKtdzyrl7MLZHZJ/fa7xRi0ga33KSJRoE174bwHS8iga9
	 RD0ZzYbGaAhWuMj0uZPICMMLhf6xxbXWYDCBVAvOs09irrjAq7JrtuwGQzU5Bz2q5zMkS
	 7oummyWIktGmd5hJlh3Nx64+AYbUy9Ev0fG5qNbLLrr5K6+wO6A8DGoAkjCdFE1d0ylsz
	 e/CzLLZEEzHvR2hnimqsj98nhwAFexqB9d7hbitqO5bs1cVhCFq5IkxcpWaxojiT0jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=YLjtG6RK;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2498A606A31F
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 23:06:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2498A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=YLjtG6RK
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so30679485e9.2
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 15:06:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798326415; x=1798931215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZcVhjAsr9R/21+H4jSWtIR+H3V47gEKEwRzBrhY0DlM=;
        b=YLjtG6RK+KOLiDLRSud+EOG7pQI/hMpLw3HyvLz/exrpocxBLDz+HldfNH0j9HcABB
         aXmSDjSnJoOKlNm+/0H2vDAXIwYUzxVDtxaf6hmalM9akNrvOXLeQKd4Zl3DIW87NtCT
         C9tH0TdMjjFFwj46/u83FxjbOaW26ZAdCsSuRTt5Kom8ZirZwgBP15cbNWts6o36BQh3
         FZXDMRUAL7r0mOTbvxDA02fEpVOwdMtlO8MYy1S/fKUvnYc7RioNNUufqroZpIpeTu8F
         i+SCgZcmHvWqUbm6qlq5tTBCjicZyP4TwudZvRrNRFChy9bwuwamXuOVW06eRCl3FGLH
         YOKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326415; x=1798931215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZcVhjAsr9R/21+H4jSWtIR+H3V47gEKEwRzBrhY0DlM=;
        b=m9NVMmHj+qxnWPMwKm38fSBiczM7pbZSjs6WJZI9Xnks7WFhlXy9gia4iYPkPwrIia
         xpUQEWOPf0VJeHJcxwUVZkB1k/ORzsjVOTkzMohD6XGYhJjKZj+mjIyFosphSGeM47QE
         BkL0GJ9wU/9DZMBrbvSNKfP29+YIB+FjiFeq8Lxef4dQKBb9TVrzvm0BgvKr72ITUSRf
         Xuk5LmuiDU2JEDwVndOHYm8Jzos1zCkbNBZtJq2IQkObOqUzR/a4NcBqSkwik3ZfJu32
         SRNaDINK+qgWqVtiaZwvXFtdvhQPgI2G+PqDdJG0DCuSEkAU7w3v4P9wpDRPUywtgFBg
         TqUg==
X-Gm-Message-State: AB4q+uF4SnmPA3148ykKd6FVNy1HefDKe03jeVGAO1A2rW10T/ewfoUf
	Z5Avm1zG9Mu9L/DF+f/zcd8xZUbkC8EX53kyn6/hzA4z5TeBZQDU6wUg+vrx7OlAr/F09EyAwXx
	F8uYP2+P/K4A=
X-Gm-Gg: AZFdTZc2IW0WZzbqWnrKu/iKV/w6bEgC916SX+r5z2fSeTYWuP5sukgTlI6V52kBOsn
	lkFHbx90deGP6Xg4yohRtC11tMFmXdvlonVjTc4yZnicxOLLRDT32b2SMXfF9/07cgbVQMMffGw
	zxGcWBHHJKaVUKITTeXzk+SgEehvegNqAbvLxwU03LiRwnjvjqUNo1dPnpXmvifhAMA9SiRGGWG
	6EsV8QoMD25aSLmMtRJ4jLN1bSjCI13PLcRQfsKRnyOxiIm2QBWQCGqgyhRo+Z691J84Z0SIJrV
	WhpXbnTmodLAgHMYshfwewv1vEfTsJJWlBel4GFoOKIu0JSbAwiGo1M1dbqEkvKQQDuW5tjSvkO
	RzdjzdDzG38uGaVmLTdHEqDJp2ElrvsRYA3qLDjhl7hV82KiDiFhKO8pIu+y6OQFEG9XFLh8Bk6
	2qIj19Ap4uHeb4QdkP3oPity3WimXVpgxIFOgjVUeY00a+nz1rmLHQCWucd+dNjpgMRlz7ocxKt
	sCqN6fgbYMUF12852CVr3RZorWNHGqwJudAIu8dLZ5QRIdv3pP2SgOGgw//yC9jr++lW/fOHUca
	Fr585LhAAMWLwnGh3ugknZwboN3aZNIhs7sNU/bXZ2/2FSlC4EYLFx/Xu/XUYZJtuEOGNLKqNh8
	HrSOsA/tRelEaZfuCQc7httWX0kotXFwn3go6U9bBFUCGUvKryHeogdnGyBNVIf2sGfK2v62f1j
	aYBhptR+JcQXvBlz6gWk7VCIXLJXsGjY7vfGYeqE018wftSVF6/PgcJCfPHjQPtlsBY2XtyrEnp
	itsQSWG7tZXAn9z8yOhev+9juyejQxeFT904VBOVXdp3wCo
X-Received: by 2002:a05:600c:468a:b0:4bd:c197:b827 with SMTP id 5b1f17b1804b1-4bdcf8b7635mr263463935e9.25.1798326415041;
        Sat, 26 Dec 2026 15:06:55 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm34050093f8f.48.2026.12.26.15.06.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 15:06:54 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v2 03/15] bpf: Compare packet pointers with a 64-bit jump
Date: Sun, 27 Dec 2026 00:06:51 +0100
Message-ID: <20261226230651.41759-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-288986@kernel.org>
References: <20261226132126.95296-1-sebastian@sebastiandrazsky.com> <20261226132126.95296-4-sebastian@sebastiandrazsky.com> <sashiko-outbox-288986@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, 26 Dec 2026, sashiko-bot@kernel.org wrote:
> Should this also restart the pass when aux->speculative_first is set?

Yes, v3 will do that. A speculative state can come to the jump first, from
an earlier call of the function or an earlier trip of a loop, and v2 does
not check it again with the 64-bit jump. Without CAP_PERFMON a barrier can
be missing because of that, or there is one that the program does not need.
I have a program for each, and they become selftests. My answer to the
review of v1 was wrong here: the state does not change the jump, but the
result of its check stays.

A missing barrier gives a loader nothing that it cannot already do in
bpf-next, as far as I can see: a call gets no barrier there either if one
jump bounds its size.

> Can widening BPF_JMP32 to BPF_JMP here leave stale zext_dst flags on 32-bit
> definitions that feed the jump?

Yes, but no real run depends on them. If the jump gets 64 bits, both
registers have packet pointers in each real run, and no 32-bit operation
leaves a packet pointer in a register. Only the load of data, data_meta or
data_end from the context is a 32-bit insn, and the flag is computed again
when that load is converted.

On a speculative path the upper half can be wrong, also with v3, and then
the bounds behind the jump can be wrong there. That is the same as a wrong
guess of this jump: no other insn reads the upper half, or the flag would
be set. So v3 gets a comment about the flag and no other code.
