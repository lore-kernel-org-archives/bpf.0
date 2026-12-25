Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209945;
	b=GKl01FaiRoZGHxL1jG6kWlTmY+7al28HfBwnRJixmSJhUMinu69BNM0L658ebTqNOslP
	 0djUaVvWxQVPPRjFY4AnouiCkMze53SdnKbm8bVPjwYHKYkBYCKj9jl2kH7nvUxRAm3as
	 6pEwbNhyUPu23hUAQWLt0P/qgO2x2uTCWTmN6u/Ly13yxZRimAlpwO5F6TI2eMAsOVXdN
	 rE7DBOJe9eOOPksxiCYpi5hQFQzOYG8PSPgocy1GQ7a/Zd/NIvbD3n9X6eNseZcJ+oWGF
	 ET1MO8iBxdLERBdyPIt/4sUcgWcVcVN7u0eWIRhpVjS1/fu437An8iaFQH//g+1Ydhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TkVeMXdFgcoQWZRI5+kM1SHpEH+MzhevE+6+8HS75PY=;
	b=SnpNoERRacAnXfhaBN4zyiizIvcozvFwvtw6ZW0zksO5dgdqEduCjKViiootr5UL5/wL
	 UWuffS/bxsDyiyFt2MY5lrOXDe2XSQLN7xGCmJmdQlB9VjPj0+DL7AmrnvzTPiphOUJdk
	 Xjdx+3qlJNAMyXTeZoFxwDIy099viyMOJ5vbFGOTbfpz2d/6TJxkiU/lHQHXdh1bkcGY+
	 /R5PSKqxnZqWHN4Fu7KGdI9ODNUq0wICucZcL3G0YCDLpzKAHJ2Z0VQPzjaNB8Qk65Gkb
	 q1Rnw08UTcrxTyD3V+Zb27WfMHV26K840+XX876g44Va89YHWPDHBxy7qpOXBXeOxMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=B3z15s3a;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D13606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 14:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04D13606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=B3z15s3a
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so24096045e9.1
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 06:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798209943; x=1798814743; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TkVeMXdFgcoQWZRI5+kM1SHpEH+MzhevE+6+8HS75PY=;
        b=B3z15s3a6EIM1yRKP4B5I3Y4leVl5qbAkr0bSgryFPGeT/HEfPuB07dDFedsXN7734
         ZYe0Uxi3mHmw3zDS0khzu2lenT5NYa+4grRAV07vZMf1hUXZ5FbW/x5CBZMUUSFfm7hw
         iwawdKlDxEGy90weW2OiKnhDCipz30UW23FezWC9QFTZBRCx+6/6kgadOg6yR1RbHlT1
         bFM1iRlgeAOLy+vV+usLi1IzSf6rAZkcflWrL9oaKWM2snx4SlHqcZ05zX2IZ30t/Ee5
         KBEztHls16rLYUctypTy9n4lWMWCXSWZlTDsuOFd+wZFrqrSR0Ho0xrYwe5Vqy3EGwbz
         lABA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209943; x=1798814743;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TkVeMXdFgcoQWZRI5+kM1SHpEH+MzhevE+6+8HS75PY=;
        b=QDjkvenUCWapngYGE2KSuCVMZEGHxu/qoUxioXqpOTncMS+q+mZhwBx99YAYergmZt
         xsbR6EfGzkrmDaPWWNIgg+o4kINWn0jCjKvYlygGnP5uez7WUHcEaKclVlzu6mK1zMA0
         Gs2KogWSvSwXpXzaQ+bfq5CXAKJl7uxM2eSpjirG0goj/CafLBdBqaVwym+2/nqnvGK2
         0y57Z8EUhPUM6efcFtSA6kWuA7jjBhtyWg1JGrB9g7uDABAwN+sJ35SJT9myI9M14YzN
         CFlqCfKFscxsYoM1hW0+5H3Ey92KBz2eEQ3oJ5I2z0bMtwlgIhlUgpRsgNKdfTT0jNDC
         gKmg==
X-Gm-Message-State: AB4q+uF5+ZFP2SfC+8nY55b3S53Tith7LVDULDFHttL+8LobwNh+Rni/
	eGzKVQMHO4XGAKDj6c+eiFdN/n2j5+v7mGR/p4Psls6ylmdPE/2heB3n4VfUGS2viVtX
X-Gm-Gg: AZFdTZepCGqAqA12qNePNb329qF6TmWpPwk3PTgynse2fHzOR+KbA8sPqOcb3JvBk4q
	Ne8dll1UpUSROJr4bxwcRM5l7vFAbEZBdTlZhbuGYvEaD9aoQUg1UP3wsz+lx+XsKYlP/Zh0rVa
	MxshChuFVJ5f1gYLM5HXg6EHxpku3kYr7lJloocaIMMzUvCatYC4GjD2Bd0APqVM3+sKNiLtIdM
	q2fDzioLgXXuCLFpOgD3zbIgcCrNpn+H5xVdWpF4bsiMBxXdI+PWFDU6ZQF/6QdRpptF0jTExvn
	IHCQtRMCIawHszCzjivP0dFj2wvG7uuC39emTDruyalVHB7fDg0FZqfFnRLlsxnTh/EZG/mChjh
	crfhSb0EwUWv4gh9IsqzWE47RO48oeIVqcDQyXwCTTdanUGmmr4h5wR7cT8besqESel9ipbOJSJ
	mSI8FBerD2Wi3xX3Ery0mudQ46px1ts37wOf3YsFknoqMCUgBk+U5rVcoCQhnaLZs3S8dTmoUHe
	ylErc42EbRDCIAfhVCXN8xEFEnBcxAuIQ6bf8/SiCQOOzjgo98hgBP2AvEzwzcOUyzWx7TFlPKR
	WKLi3COP2bSsKwxtEQhGU/hkM2X+00LgUV91BdzZvn0B06ZixmpIXZ/f/R1KJQPfU6uZSw320Iz
	1ARiFmOnSc4S86SDnREfBj6nZxfALVZALjoOgM9bRXpsDx9EZw/AqBxbM353vLMVOkA4QLMau3U
	mSWZebyDB8gCQiPsj5gjy1r5wNg2qeQQzUl1hO+qVlrMIcAMyDCXRCXQciAA==
X-Received: by 2002:a05:600c:4f06:b0:4bb:f74e:eafc with SMTP id 5b1f17b1804b1-4bdcf8bed1fmr203416345e9.31.1798209942976;
        Fri, 25 Dec 2026 06:45:42 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm507121675e9.12.2026.12.25.06.45.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:45:42 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next 06/15] bpf: Search the equations for the largest offset of an access
Date: Fri, 25 Dec 2026 15:45:41 +0100
Message-ID: <20261225144541.26551-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-288275@kernel.org>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com> <20261225130949.55536-7-sebastian@sebastiandrazsky.com> <sashiko-outbox-288275@kernel.org>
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

On Fri, 25 Dec 2026, sashiko-bot@kernel.org wrote:
> Can max_of_sum() skip link_sym_equations() when none of the terms in
> forms[0].sum is a sym?

Yes, v2 does. It only cost time. Kernel instructions to load a program
with 200 helper calls and 45 unrelated sums:

	without the series	20.7M
	v1			21.8M
	v2			20.9M

> Does each pass with longer > 0 re-evaluate every form already checked in
> the previous pass and charge it against MAX_FORMS?

Yes, and that can refuse a correct program: one with 31 live sums that
share a number was refused, with 30 it loaded. v2 evaluates and counts each
form once. The new selftest many_sums has 32 such sums.

The search still walks the branches that are too short for a new form.
They do not count against the limit any more, so I left that as it is.

> Should mem_end() return map_mem_size(reg->map_ptr) here instead of
> reg->map_ptr->value_size?

Yes. This was a regression: a program that passes a part of a jump table
with one target to a helper was refused. Fixed in v2, with the selftests
read_table_of_1 and read_table_of_3 in verifier_gotox.c.

> Can size_at_max_offset() return early when size_reg is constant, and pass
> reg_smax(mem_reg) + (s64)reg_umin(size_reg) instead of S64_MIN?

Yes, v2 does both. The same measurement, for calls with a constant size:

	without the series	26.8M
	v1			42.5M
	v2			26.7M
