Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796273323;
	b=fU8j9pWNQS2+H/TqwS9MzdfMq4tYjLQENiZ10P3pi3aS0soWvs35EL9UonOJATXWGEQb
	 aPncWwVqWtOpH7+7mnDaCX4iKdtBDnUmqVB9wlSN4U5w5ksgTrsJPlLx92E7n5KZ3KZ/o
	 xG2amMxZQzBVq1tfyucUxC6PKrW6KAcPKYomYu3dLolaJIniU8QTf7+x8dt+ygOGN9EX2
	 GFMtQ3BJuddVvg7Vnh3KxfqMRzvlMaRjQC/E310rl5s3hGMs/+x5GquHIlQzgnkCI54OU
	 fvcjSZOPKNwXh6RkCHpAHLsuoZnAL+wOnHjHQethgQ/0hhqRIL4KbsqlYU1dPeqWyxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=FVCX05C+ncSCpqPQgvy/Y5NaaMaixQH3nQPmCx61hZM=;
	b=zP58MBSJceCoGnYD1XbnHeqGivInGIPZxMLr0GkmRUCeCi8Gn37xfFXYl0mQ+AwI8I0H
	 YylJ0Wvm6kBrt2L/KRZBX6Y65ElYzVxz7wObXxxVt2rxnZYKFv/Yb2qZFcSwcXhT7QFSp
	 8I8quG9iEku2aYawIilUFkhgGzT6/DEzdpAxSnTFmmvL1INq+ioBYg7S5Nq0x6cvz0XFZ
	 wl/OyD+pSFSL/99T6YUCF1h2XGQold056iddiCvhJYe6d6WZsALglgZQiNUZAZnS499zH
	 Mj4DE0dqSMnrcz2HdaH0WVXfjHBOiYmtxMYqIN17SU0tZ3LEez+g1I+4uhgzH4XwEjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M6q1MuGh;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE8E2606A332
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 04:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE8E2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M6q1MuGh
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f020d0169eso69451585ad.0
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 20:48:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796273322; x=1796878122; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FVCX05C+ncSCpqPQgvy/Y5NaaMaixQH3nQPmCx61hZM=;
        b=M6q1MuGhuF8FDtnxsC+0WXwOtY6+NPC2ozHumBBmoxmyyFzqo4lXjboa3LCw7qFilf
         F/IrE8ZTJzmMXRFR2Lj/KPUcZqMQXiXhbv5nSAngLpLOOupMuSU8tjVryFFotTr8L8ff
         EMuO1Qi52IaS1CJ0gPsjgeSiQkOCdMpId5JqQL/jYR2BRBYoMmPHOfjn6D6DRXPHcoAw
         cLtmuU3TW6BwHo5W+7p7lIEyPwWx5KHJK4/w9Eh4/nW9FILJjVV/mP4ZY4Wtygj37K3u
         1jiGJ77eW9+NszhRLR1lhU9ndGQMIE+33B2VIKIgdgaiR11QL28RbIVPbGd++yx3xJcQ
         XN7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796273322; x=1796878122;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FVCX05C+ncSCpqPQgvy/Y5NaaMaixQH3nQPmCx61hZM=;
        b=U5Dor4dunGzOEH4zRuq1Rfajf3zP6BOkn3WO3O0YEXNcCg0SnWGngM2F3jpNJVnIJn
         TMgUHC4dZkS42mD6kqizxDmSZagfpbmLg8ymcFrt6VMmPFAj95NA1+BrFRA1T3nBFZpq
         N48Ms4CaBtKwh3O8i0DotCIG+FTT46LIjIQBj7eR6f1NtJvwuotKjbFN/Iz6GBSw+nv6
         STdG9g7q8g2TYsNbmpHTgy69KXp7Je9/qeMYmr7CacqZnoQnU98VVIECaLFGU581k+8X
         nCe+U8X8GchuOZtr+V+r2YY6GxDK0Y9ctFg/Xbkbr2e5l4yMPufvZqoE1nd+0gPlW7XD
         N3hQ==
X-Forwarded-Encrypted: i=1; AL+hErFwh2aDBspSnHur4c5Im02n9nQf9hWBG4hhj/Ro9f4Xf3i8F1gCR+mS20HL0SX45RcFKSE=@vger.kernel.org
X-Gm-Message-State: APuU4Z89yed3nd/sTpRUQp2xBr/ho9fTVoPm3v4NB3fkjHcakyRngDVs
	8NR5US1dqG7VZGw6P8wSzqI0q9qkqDAiHrjyocx2jvmbePCQ1Nbmgh95
X-Gm-Gg: AZFdTZdwsdMdvL2Wk40iegiAHszl91m18MGpvWlsR80eBagiICSDj5WUJceeSsu/qDY
	pTflFJkMqXE1gF3pLzeW/u8oCWp2VoMeW5jRxoQdiILkXSJXZrlYww4MolccQK94fib30A51EhF
	a17xHLLmGr8uRshvgCPLOHm/qymYZ877HivOiT/ZdCqhxNgwHBfC6p+TboKgppCrnHXu8XNirsL
	2bwXnXNayjL9Hp/vLU5KfrI4QoEFpOe5bwzuPVSE5wv+z6TisRaoQH+6NoPL2VVv05RNPQfvdrz
	DclJYAwQiU8vzASQihceb8Q16ddBjgpT6mVkilWw2RLNO5esXwgSNv/JR57R/OjgoAIM7OExckB
	qd9eXsgmIPLBDfJ0wMRpTo64jDdE9DRIBuRUmEdJ4zAeodr2hi1rhb2KAqNmA5qgo4P+krMAnrk
	ZgGVd8TpkbPjPbwvu9Wz0QdxOGFBWNoCAl26HhTR2zNBbsh0e8Iwe2efbqq4yK7sDlD8xmzFo94
	WaLdNiSaSSklDVnEUMOE9XscLXcRWPBeqt++S9ENvskR/W2Qi5cNNHvuRX7VvNi50CT0NLKfaRP
	Mxnn0iJ1vD+orqk5Qxf59gl7oCEDk8WjjcjvXMjvrgquoRb4R2Swrw6nN9IuWaZfQf6GXUjWIHR
	3SOrZ9neLTz2k7nsma3A+lAOMqkP4mUd+SBTfykxsmu7xNEu/I4awFa4=
X-Received: by 2002:a17:902:ec82:b0:2ef:f3ce:1e91 with SMTP id d9443c01a7336-2f03f17ce3emr458297915ad.9.1796273321854;
        Wed, 02 Dec 2026 20:48:41 -0800 (PST)
Received: from localhost ([153.61.198.240])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f120016sm213471875ad.58.2026.12.02.20.48.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 20:48:41 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 04:48:41 +0000
Message-Id: <DNATQZRSALHZ.3VEYGIOVIMDFN@gmail.com>
Subject: Re: [PATCH bpf v3 1/9] bpf, sockmap: Fix copied_seq updates with
 strparser
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Jiayuan Chen" <jiayuan.chen@linux.dev>,
 <sashiko-reviews@lists.linux.dev>, <bpf@vger.kernel.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261202143337.400831-1-jiayuan.chen@linux.dev>
 <20261202143337.400831-2-jiayuan.chen@linux.dev>
 <sashiko-outbox-246031@kernel.org>
 <a93e6c37-fa15-47fe-925e-995361884755@linux.dev>
In-Reply-To: <a93e6c37-fa15-47fe-925e-995361884755@linux.dev>

On Wed Dec 2, 2026 at 3:40 PM UTC, Jiayuan Chen wrote:
>
> Alternatively, I'm planning retire strparser with sockmap in bpf-next.

I don't think we're converging.
My bots finding plenty of bugs in this series too.

Pls send a patch to disable sockmap and strparser for bpf tree.
Let it rip.

