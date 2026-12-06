Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597884;
	b=j1n+43qkXj11FehI6CN796AzaX0ksVuhEPZa3IT8SfWczsxnBPUlPWcXUolq12W8EovR
	 +AqKK2mPOyWJKGzgqsZR6NZDHtgD9oAU/5bWAPHmImKdsvy474QqjiT/uauR9JCZmUOq+
	 zsSThcLXfccrEsPBd6OqXwuTRpERSIe+USo0Jl59fsQch4sVxAJ2cY5KH5TG8EGruxh8w
	 BtkguHFyKH8u65Q1lpPN/h11YjSUye4LwVLauzDMzMe20R4ZSx7UPM0cwlx3vyy2Om0Cl
	 Q04GHrBmSDzsslqHaw1wGs5I5B+xv+VBDgxawgdxRepXz7R8AvKXLVMUJXW7P7QSjew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=jqgbv4j4H78EXxnbxpNe7b6zawr/+zmWBjdeUQGhfM0=;
	b=mFISYESrXSIu4yQRYxEB42F9Rk74Bu9N7fyiTYGBi5cl15/VG1JR11Pnj1eBoD6ISJD8
	 CMSE42c+uUC96djfgMPpb816K58AUUaDb1GiUc2niu2AM7TDcgdUiEbuy8gx9tlXgukc6
	 99JcYX06mwl4YDSwgp8fYMknf30OFwRSjJPIEM1RUYambBbX057HWH04uj1mVjmaSvIIi
	 spbQhHnc8BBTjnzOFZenniAfbRDAFnZVasACwwIAQ61sedVmoPVHlGnGmdGOMCZ8cHdtu
	 ZcfH45FMAr1vRqd48UJUvkhY+RGJQkQ6ofLL1BZ51gDfxiSkow5YIo7YO4X2wcQL3fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A1hUUFaY;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D5FA606A321
	for <bpf@vger.kernel.org>; Sun,  6 Dec 2026 22:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D5FA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A1hUUFaY
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e060f22dc2so392791b3a.0
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 14:58:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796597884; x=1797202684; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jqgbv4j4H78EXxnbxpNe7b6zawr/+zmWBjdeUQGhfM0=;
        b=A1hUUFaYo4PBtSAsB3YDBn/ibslj/UVaRtQloaxjW+2NlrMVXW7gXja9KmSHmHVhYj
         YU4zAhn9LYXflMTY5WXT7w0PmN4Wdt4b+Le6EjK68M0yS+g23FYiYqj/x3yEii1wwBF2
         8OWyZ32xUr1G9S8XdNjgEx6/5qZKLaPzP5Nzpl/Ron8Pe9aK//uTaOQRsunlHGRcwwvI
         BE4wG0SrkF6C1QtEVR4Woc/JwiAoMCdBrTBkongcifdnCwif1Ywbny+FDtFXnO0gaCnT
         IaDXCrf1UgPcugP2En6SWRE62DM5vR3vRXEkpYGRJY7kGqk6W1DfQr045u02ODdd1tPB
         c/vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796597884; x=1797202684;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jqgbv4j4H78EXxnbxpNe7b6zawr/+zmWBjdeUQGhfM0=;
        b=yKjE0GYAdM9bhJEw51RWjLq8Bby4sOQBO9UeomXjl58y7+RcDCFiJAPGw9gfy0ETEN
         VG8txMIwXDTBieo1zyb9h8B0w8oxzRY3g0nYpnwE+Tr9chw5d+VkO/eNnwxT1/AlgL1L
         oVoAeTxaj92L3agRnksFOM3mMgpWTCYR3AGgLUKHFNPNPSOhLm7JnszlSNn5Au/0w9e0
         HO1WaJIpXNwD/Z9WBav2Xx3ZdV9Xcg3D2zynYkPlWq9OL/Q911P3W4FUODqjuerAyxOX
         TBL0uvtvA7Pvz+JX0OZ+1/O/C2/MouArARVbWZ2GuQExmoVeWKj5aitIG+lymCfynYjb
         BFeA==
X-Forwarded-Encrypted: i=1; AL+hErHsbOutaxmEcq4E1o0grCoC+4P7l8ZoU6GfqDdQtWklQjeGISZVHu1Vinl/25zxMCgX2fM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOrOaGAEdAuzhnlX551zhQxKYQu8gilHrWEM7jc2dfPFFMH6GN
	rUrk+tILvdVJzF6yG68bUN2LftSUBRDkZXr3OpwUsBQ4GHLr9wc0XyGW
X-Gm-Gg: AZFdTZcALaWlgkK7XGwbzmJpFWQP3nILXOTyrd8jtueyXWjgBmxX0Lek94fukTOjCIT
	c/Dn74BLAPjudB7QKkv81vqE4lmtNwaIqhb3RHSEk6wsckpWXlQCTOPPKiWOtcXibhrMr6XtHPR
	caotK1c5fh7cjL/ycDgyq1M+6110olXbPFGF1FCAfpBCsvcPCBfEljMGcEo6Q3CEX7asb0QX73E
	HLqyBRlGzozcqkgTOVdLCcih1jzxa8JjzpJJtyE0yaPYx5Fv0Pi4MfjVcp5wIJGUJskHnpGkGgy
	LTJJCan3CcBDWNscwuhdGf5O55vrpAEP/wJS/m6iJtSlDYxEeK+DLJP0pOcRGXf/JQ2KuCfWPCG
	/x21oJfALTXrnKy+JfCXB9wH2aDO4UPUltc9X7CgRcrLPQsZhSSB40NjJfSPOLUYAaYoOPgvLUx
	ALO3YYTiaw7NHYMyAkTl/5QpvM4tPIaSHg7msq/B+4BKZm4/phbvZg5EyR+W9cokHJFNYbXV0eJ
	xmaTfQMzJQvYdJLek64znBljX/4uIWFA54EaWkscZqukLdmB4zjRkqm4tyQe2a8GipLJHA5EQ+7
	ijmaoDFtr8IjIzfvdmPAN882jge7eTLdLXBV5FVPjbaUkjVqtZx2PjY6rsWFm6obt0EMmbRzX0V
	3AKn8QiO8juxb6NuRYnsotZzZtTYewR7krj0ahVSuPiWtVvp209EzcfsouA==
X-Received: by 2002:a17:90b:380c:b0:3ac:9599:a689 with SMTP id 98e67ed59e1d1-3b5e0622a36mr6945781a91.34.1796597883486;
        Sun, 06 Dec 2026 14:58:03 -0800 (PST)
Received: from localhost ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5de04dbbasm13497184a91.6.2026.12.06.14.58.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 14:58:03 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sun, 06 Dec 2026 22:58:02 +0000
Message-Id: <DNE0SPAE1M31.FXO0BT6E7OH@gmail.com>
Cc: "Kaitao Cheng" <chengkaitao@kylinos.cn>, "Kaitao Cheng"
 <kaitao.cheng@linux.dev>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, <bpf@vger.kernel.org>,
 "Zhenwen Liang" <zhenwenliang@google.com>
Subject: Re: Request to backport cb339ac61d72 ("bpf: refactor __bpf_list_del
 to take list node pointer") to 6.18.y and 6.12.y
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Sasha Levin" <sashal@kernel.org>, <stable@vger.kernel.org>
In-Reply-To: <2026-12-06-1-daily-reply-0017@kernel.org>
References: <20261205185145.681529-1-zhenwenliang@google.com> <2026-12-06-1-daily-reply-0017@kernel.org>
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

On Sun, 6 Dec 2026 16:24:08 -0500, Sasha Levin wrote:
> Ugh, why do we need it?

We don't.

The only fix in there is smp_store_release() in __bpf_list_del().
It closes a race on arm64: one prog pops a refcounted node while another
prog adds it to a different list. The race is theoretical.
Similar "fix" went into bpf-next recently.
Not a candidate for backport either.
