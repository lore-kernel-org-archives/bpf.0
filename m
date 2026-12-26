Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326430;
	b=42hJjAL0Lv/IZoMrbzaaULF+xiy0E62t8UJkqQ025CzefmOTpl5p/aKOHZ8NmlM6nhkZ
	 0GlfCNxXtb9CCQuBqX82ZGTqcE7xKho9Gho4LLzHKiZblVxqPBYZluuzyEZr2yt/Kq5sJ
	 sbnOH1OfgYb99xPX6TVYUaPCh03KBEHh2yRiv8fvsWGRq54Tvq9HaDySrdXbsQ0MAZTJR
	 94gbdxJtm6rQERY6a84vP70L1aw+Mwa0Dukt52n72Zugmf62WREO+2KmsEzpOrxMSByUQ
	 dUkJcYm5aCcD4l1pliE09I50VZnfQimtRDSk2wjwhbamqI/YtLbIyBQb3kXGtk2MctQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Au6Z+1KvIMjIlm3l/qHCAunY5KT2rmTLgQT5IQ7vKZE=;
	b=Ymx7WMytrFJbQGxX2eGWIleFskaab+pSXMoBvXv1JB3hMBHNALrzQm8EtnWb1QkZaWak
	 qryztVBG+s6A/FmFuZQ/VERECZ7nB8JJdWqRlYTaQg7zoFARSpkdx6mLlPME68L+vScPD
	 ZNY4sCfnWoJ/CGqAqOGHn23Ufwjd/hwy+wY8ldNFVcmLgDZi0reKxomN0zwdkcdHbHng+
	 TMKWZGKQ9G5Ebw7sZ+d384HS0voeBPipwys4Y8uuhZHMgIAlE25jfOXtNj4Qp1XYq0yYA
	 4dHKmfKoAerjaNOsbpsqkv3GalnHNsCvITNOiRykWwKTOL4hDoz3WK2+cEgpOurh51w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=MfgbXRiU;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61455606A31F
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 23:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61455606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=MfgbXRiU
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so30883485e9.0
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 15:07:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798326429; x=1798931229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Au6Z+1KvIMjIlm3l/qHCAunY5KT2rmTLgQT5IQ7vKZE=;
        b=MfgbXRiUl1EOZ6+wyNcyQSXIH92jvxaVXE2eozEjkR06aUJvVexncGQfpmjkPDU6kw
         ekvBZ43hkl0hcyeYs7XEUp0R83hpwP7bAUS2YlrU2otqOc4eFDHjfNFn7ONzx4LaAUbO
         sFYBq1zbtbwsYYCcsAxLogiUXqh26Xg2glN91YfhG3BUoi8GgaVpw0YYxxgxv3r6pC7X
         8owqAsp7MGiuAyNxbxJ1F23lgqSTQoDNwqvWUZbfwu2Y+2WB/nBnDnHrbEVToJ6C4LEX
         qHPTW6/DMBPrw5GNOwF4J3AuMhLbnmtoTMv9Rqa4ur3olpi/c08rIpJWgkqwMXto6hhR
         sUVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326429; x=1798931229;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Au6Z+1KvIMjIlm3l/qHCAunY5KT2rmTLgQT5IQ7vKZE=;
        b=owBGMmVFb5ztHbDxaV8Im656etuaJki1SIkVHh2wPqMycVgCLRtsQckUBgWnitN1cN
         F910dAxqM1GeyhLQfOhAm4vAKxdKG2d4VsjGFzC0scE/3plNz2OxLLIvYbNl3pj32DOY
         fZavyHwYE8EJOe5KxXeqRLM99xkgBzQsyKaKNIxgHIEN171PPY16aPrzYs+ZKyjgLVDK
         3VJSvwiEqxmGTsEh/Riye/MlvM5U7fyJoqr8zaNt4ZAeYxfmuU3WtF6ih9WyAHLjoIaD
         vufzp5iadIWUo2SUxaPTrTrQbra1FvuPydOXDdOzxbPr/Sk9Y8jTFg3U1ykj3pSdTisn
         KHew==
X-Gm-Message-State: AB4q+uGWXsFjc0z/3m24CgtPsmK3L0oEx/KT9xT2IDbOzc1DnfVnzvGs
	GCAsQtUrGmYFWoFkJLSWCs7k3cPmmYB/8Rw/zRHzJMTGQnpaf4Zkh7TMSSI/M0oqkWR3xjd30V9
	yK2lfHFnIR/c=
X-Gm-Gg: AZFdTZeGpx7jWIMD8K73Mp/lR/jPVtRRBuh6FBDSg7f9uTmGzcoPWLgSqaYhsv5fLIA
	YIV9/OZInxA2pKAABysHoTIMAFbNiFHUIykggEQcEJyHwf2VjqkSX/m2uAl8Mi/mYsgxYSd1jPL
	63fFTSREiFyHIaWggB9sLwKN8UcB5cNpXgnNuk9Rwu8Oh/c7jD/UeqkpWXADO5ntXFRaOJwvAoN
	t/kTh9yJisnOqZ8F00YyXIr+pqS6OAqs+PpGo9ppC3kBmduH4QSoTVI/poEK1yE3BRNCxg2EfWN
	WTheeKyapw7fcN2mMUegWW6J3+Cwo4B711Kz5uuqbTUfx3pm3GA7tKU/nGanFjs1JuyRdw/YIq1
	l/vM4aHrKZiuNTPUMcBB+Sh0L+QTYIYrBGBHnySGNdv+QfDWc3Q1t/xPmMK88+CTB24GfRllDtO
	3SPWH1FCLnjcm4yC+2Yis9OSZQ6ifu5CfqcQOiTOXo1+d9zgZzpSSSpKZH9Ri+RUo/TOlq8bfWI
	Fed14rsoQaQaufLqpkugzISJbW+gNLcCMQMGd9QR9ZZM/Uv+w/gLjjctjBXnMLRywCMVVlW0obH
	cBORHHrNKmuhnkX331qDc/mRCVD6BUcmOp69svGMgXQxgHU1/RmMwgAc4dKPmysSScV4FZwHM83
	fskJ0Odtw4uXVHP95yOeV252e6PLw/bPG6DydAJgYSsY8pjXEGX7au1fr4CuOosRUjUxa6JgEU6
	6pT2WX/HONdMkFMky8uzvizq8jpdvYKuWfkiwEZsagZK21KVbW/39+OR/lMg7Sp3uKZx3S0eMS1
	kEXm/m1hbprC/Z2UfXYvSC5JEEaJqS7gXrbf6R7/uKzE5rOVuyB9QL53xjgDJkKaYiqWmc=
X-Received: by 2002:a05:6000:200c:b0:4ef:ecf4:f6d4 with SMTP id ffacd0b85a97d-4effe8b98camr30764720f8f.7.1798326428808;
        Sat, 26 Dec 2026 15:07:08 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1392ffdd5sm29360921f8f.51.2026.12.26.15.07.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 15:07:08 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v2 07/15] bpf: Relate two numbers that a jump compares
Date: Sun, 27 Dec 2026 00:07:06 +0100
Message-ID: <20261226230706.41834-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-288976@kernel.org>
References: <20261226132126.95296-1-sebastian@sebastiandrazsky.com> <20261226132126.95296-8-sebastian@sebastiandrazsky.com> <sashiko-outbox-288976@kernel.org>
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
> Does this call bpf_equations_clean() on every peeled trip of an
> inequality loop?

Not for the loop in your example. i starts with 0, so it is a constant in
each peeled trip, and needs_distance() returns before that. If i starts with
an unknown number and the test is at the top, the end of the trip before has
mostly cleaned the table already. Later trips do the full work again if the
test is at the bottom or uses a new sum such as i + 8, and in loops over a
packet. The worst loop that I measured, adler32 over a packet, spends 6.7%
of its cost there.

> Checking whether a difference equation already exists via
> bpf_xreg_expr() and bpf_find_next_diff() before calling
> bpf_equations_clean() would avoid these redundant normalizations.

I tried it. The tests of the series take 0.04% fewer instructions of the
kernel. But most of the loops that clean a lot take more, for example the
one with adler32 8.09 million instead of 7.74 million. I think the reason is
that the two paths of the jump then copy a table that is not clean. So I
leave it.

> Can needs_distance() avoid scanning the equation tables when neither
> operand is in data_deps?

It could. The scans are 0.02% to 0.03% of the cost in the programs of bcc,
cilium, sched_ext and tetragon, and at most 0.08% in one program. That is
not worth another condition in this function.
