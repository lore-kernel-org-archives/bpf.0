Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270634;
	b=XoBMGgod/Dfdujy1VpYFLaEIWc1YERX3CQYOwRfkmx89X5aWtl7zGlf+uKb2LMTiYqgX
	 /6xIR5d0KpAkeYinMRZctFO2NuxH7jzzehC9Xw4DcTCCZnc3aDCCWL+s+EJgXigXDT1n+
	 oHkE0XuTCd131b7zyOnI44+ypGEjG0oKNcuqFSwnKPqGd4LEKF4U9A0Jli54FhjHbRCpS
	 6Sgbn+KWifPRF2UDR3VS50t3+CwxifURPWSvbIVMtCfaIythhHBr7L87wACQeXpezWpbO
	 QaZuI53af3NVdRiTwKN8YqvZuKc0ETUarwxzxZrFwMnTgnVBCjsRZ6oagItHoB9xkgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=KzcM2U7f6Xw8pA2df1FSAUSgsd04+Z9NNsH15U8GTYw=;
	b=WyYr2TR9DdwwAx3cwLUrMkD5OTKSqnomVE0vy3fiZbOa4DCRHZBSio+lF4N6s4yREi9h
	 VFWtspagS6TKMpx0IJwSSoB6RgOlLVKRTzuWv5PCxm58XjV1/kHfjNUTcR4gsFaeK9B08
	 mgXz1md9OWU5BmUIS4HwIYdBLGsTkxCerEIMZjBswF53uxVddzLtod6suPJUGjsTgfVyO
	 HgIAIpWxQt2v0R2Y9ZtdzlJIo814eSCCuJ/4NGfjPXNTWadLPoI3Bl1LtkNCD6Dk1YXo9
	 F/nrpYbIltE7ZxWsVnwfyJ1OxYSWPLGOX4heee2w1cI/CvwfwBpjjKK4HaSp3GuClgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u/r5Xetd";
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0BD2606A32D
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 04:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0BD2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u/r5Xetd
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f11330e550so35138505ad.0
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 20:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796270633; x=1796875433; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KzcM2U7f6Xw8pA2df1FSAUSgsd04+Z9NNsH15U8GTYw=;
        b=u/r5XetdSY+HWT6jxUGz/CWtonP8yyXNZFdmL5ERH9GLNrfclvnzyzDqUg5BqlEHaS
         osh1fvKFeNbHrFzp/tuaQiKMXtmmCYTOUpl/3bUV77zz5xgXVJUyDINs9qxIRQXhkMQ8
         lAktpIoNjhr86nUoKxlIDp28RS1O5NB4SYzjgLCUxGyRdr9Yf1T2mzONaY6iar5xRhRv
         ttxQXk/XxhAigW+hvdbWNvMbzs7GyKTYovK8T9dA9IEyG/8IdIab2fQRL+gcP+EYEb66
         WwWrMr/23qIzcLg/L0COgSpt6jQmLmxY8mQrtkvPGeJemRr1YTdGKxrRVUBa7m1wN20m
         mbcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796270633; x=1796875433;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KzcM2U7f6Xw8pA2df1FSAUSgsd04+Z9NNsH15U8GTYw=;
        b=VDi7UMSVjfKZI5U8Q/O/plADaaF3wwIBX8GcR7nJB2Kzn7a++PZ83sBJXsbrBCS3V2
         qrIFBgBy6rvoQQEuGCJSoWS2AlBO62oC58PcOpvzbZCB19HrU1y9nk9YVsSt30uYpOjd
         C/NoYdC4Paxinpo2OGNYeIBdisTsSAHo4VlPzWdIB3xydQCwlknzul5TVuGJqAbEwXjM
         IgWrJDz1RiTMoUpxrnHndvKX87oJ21bmmnCWklxNXy9fMYJcqOyAd9u1HhDGci6Qc5YS
         Y9tr92suw3lrEO7HGQ/Zt4aSRt0+z8IXmRn/aWrA14FeOod7/mL6B6lp74yhn7mw52tX
         2VjA==
X-Forwarded-Encrypted: i=1; AL+hErFGKeMJbkp91Hpq4SHJponb1cmIXG561qmNxP4Zb3TyeQvfv9Uomi71TwtikFOtKtzNrTQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7Ce1zgS+3CZyVqlZhfrw4J/3mX5OU9hd15jInSIG3FiraiKLU
	AtUyZ/bCgas71Bex/nhY5WKqtuzW/wEc9Z/cuL+DLNVedcef+OhqzIgr
X-Gm-Gg: AZFdTZdjC1JGGS3iSVdwx4Go4LCMUpPQ3hzeuqiL+HAgA4Sm5fy84Kfjd3Cd/huZ1w6
	97XDX/RFXcKgBpUcJE0RxBUJMBJLkcd/8mMJLy4bSl3sT7PH9JEbBr/f+NfPYNnk675gwlypeOg
	XouondJJKwx/EhVe8j/emYRa3mOoioxoz98WhFIckUFcyDlZ7dF2p1u6YPVUevXUaVy+OvUWIqZ
	ZP9YYeEdSC9Yn2ME6oTKcvAYJyxCoCfU4hh0rPXd8/Oqn1KkVQfxXct7EpMhlR/nnpsZuy9Q3ct
	DR2XNrfCLCVV/xukgrWPc/nJwoK/2EY4sP0EUG2cCjf7m4ZBX3oF7RKA79nz/x0yvuETuPS/kxr
	Gz6u5gZ5NPoXeNKgaJ7M4JvbZUpZOIzhExeKKgz0hNE7QNqTer6F/OZopIyJ5EtifNmnaiRSQo5
	EKr5xPpLU+lv9/MQyyoCR7ON9LwT9l1floClGWHe5qqGFBO9VdcGum3VoyZW0eEnNxootwPfSGK
	C4Z8P/h78CfWivRoaqX8I8nrAv7UDx6VlWsfMnNut4t5XQG3MduyAMJBeA1epnaby22aHUKb48u
	viEWwZghO0xy+pkq0rTI1YGRsKQ3tXPeeETFY5+DeD/U/ipjwd3glrpO7wknsVAqxYPmWcdwpWv
	lbC2DyMnp1fr3p7X+xaM4FyqPoIrgUMs4Iw==
X-Received: by 2002:a17:903:18c:b0:2f0:6e32:1170 with SMTP id d9443c01a7336-2f06e321305mr372476175ad.46.1796270632729;
        Wed, 02 Dec 2026 20:03:52 -0800 (PST)
Received: from localhost ([153.61.198.255])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04a49cfffsm203533485ad.46.2026.12.02.20.03.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 20:03:52 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 04:03:52 +0000
Message-Id: <DNASSOF0GVMD.AAPF3FCZ8AHQ@gmail.com>
Cc: <andrii@kernel.org>, <bpf@vger.kernel.org>, <yatsenko@meta.com>
Subject: Re: [PATCH] bpf: Mix the seed into 8-byte resizable hashtab keys
 before folding
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Mykyta Yatsenko" <mykyta.yatsenko5@gmail.com>, "Hao Peng"
 <flyingpenghao@gmail.com>
In-Reply-To: <cd92450a-b149-425e-b4f6-397c1d0479e4@gmail.com>
References: <20261130140332.80373-1-flyingpeng@tencent.com> <DN92K6ZOESRF.3F4B146XQP25R@gmail.com> <CAPm50aKE55mmQ6wmaJVcJxY-e+TK1N9p9CEwFu==aadr-NnKsw@mail.gmail.com> <cd92450a-b149-425e-b4f6-397c1d0479e4@gmail.com>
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

On Tue, Dec 01, 2026 at 10:29 PM Mykyta Yatsenko <mykyta.yatsenko5@gmail.com> wrote:
> My results: jhash_2words() makes lookups with 8-byte keys slower:
>  -35% at 1K and -74% to -77% at 1M.

That looks like the default keys of the bench, key[0] = i + 1.
On random keys Hao sees -10% to -22%. It's still a lot for this path.

> We can use another simple hash function to protect from equal halves
> hashing to same values, for example:
>
> static __always_inline u32 rhtab_hashfn_long(const void *data, u32 len, u32 seed)
> {
> 	u64 x = *(const unsigned long *)data ^ seed;
>
> 	return (x ^ (x >> 33)) * GOLDEN_RATIO_64 >> 32;
> }

Makes sense to me.
It fixes pointer keys too. Today 64 byte aligned pointers from one 4G
range use one bucket out of 64. They hit the same -EBUSY.

> Of course it does not protect from malicious uses.

That's ok.

Hao,
pls respin with this function and add its seq and rand numbers.

pw-bot: cr
