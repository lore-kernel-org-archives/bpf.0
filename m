Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.214.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797643477;
	b=lJiVzQ4/DM+DMAZi/CZR7V8WRv3Q0194ETUV5bUSvc2FDqpzHb/yR1DGC0Bco1jFv8MM
	 ZRfvDgNosQn154eUgnblHQjNTfcoO1roin6KkQAjR2gPbF/7mDIp6Z5JVa2MiTUclXdWF
	 0a8ed+LWdV8yudotWHiuxEPgzJZwxIZSFbqjvt+LPbi27Xv88h7gznNdLFU+jQ88d20lm
	 rXwunhNMDKuxL2Mm5iCR5UYgU6mduttNgNuYp4h0jW46YfSAoTOqbsyzeaI4PN8LsAqSW
	 q43D0yhgo6UGEyixopCuvhTc0Zc9K6toxT/ovRiTkGdJ6U5Hg5JOAUFKoACMnT3jvCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797643477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=n865b+71YVVT1YTqVzCohCjvWMu2uhM0O9yEJwdzfPI=;
	b=EOldlGuiKJPbAocnHj7tbECrVrVdUAFyWxm+C9Hr2So+e6wbkPIwGcbZLFnEPGptCucI
	 VlSNO0PLWcjWlgz/BiIExkkmM5C0Fw98I57/S0YsMC7rPPL0wcXCJS5zKTlLdOo9Fazhh
	 LXX4lcy7qHgz/K3cL7yJqfrz6fJf2jNoUGHdJWcfEEfKxdBYqFoI0Lz1adpMtUiluSrQQ
	 umXuvd5FW0Ttd6Hg3iOYLm8UVVI9g+WaMrMz2OkavK8lpZZ2677ep4reNKK5SA5vsyZfD
	 zGBFQxJ+901cOBKPVVOuKN/HPZYhjRe7erGjAnGrwZ2XbW2FzYB2iDWWC+VBt916RtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LoSgCt+/";
	arc=fail smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF49606A32F
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 01:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BF49606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LoSgCt+/
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f533bc59c2so17080465ad.0
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 17:24:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797643476; cv=none;
        d=google.com; s=arc-20260327;
        b=auhwxCW1kjaHN5mm+kK6mkWdgGtKaNmwRfSSHFsYH6zIamT4DAMUZPhRTcQ48JDqdk
         SAASINy66JTFajigEWyoKHz+NbYWESFWIvp7XFB5x5HGp0KWM5c0zFCybI5cJSM32K9x
         PC0PEr3p1ZR46/41VG7/NtinA/E3pfMuzXAlae9d8ioXM4kWJd1n1qkf3bGqIXL3rU71
         ql9nte15pL/1d68uMiFKO4Nlehc5qxDwadk8UTz1cJVBK+x5tEdBlSUBwplOgJBXcAxs
         GnPeCaL+cLCgFWXZwWz/mvABI5BuvG4mALhBP1JNfr5ZWnY1USc6uhiTSepb7CxFE/qh
         dI6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=n865b+71YVVT1YTqVzCohCjvWMu2uhM0O9yEJwdzfPI=;
        fh=BfvEeye3puHrgef4QXuRbRzcxnFogue3xgoF3QFBJGs=;
        b=RK12A7MOxQ9NI/Q+/Xrkzj1JlkjkvbQD643BzQX/r2eRDFEfwlQhbkOaEElaBMEfsZ
         TyMaU7UEFCwilw+iOEUkYB05XuhW/5l32hwlUDQElS2YOK4SWv69SYfvPgXMjVyZxIkg
         O/5hifI+a/Ftq7WmWaVkaYTpFaSdRM2NQsHBg2IALuGsHeRUTX27FQT5xzMtpWdBqJTF
         RnPjr2Lyq/TMIUsAmIu267rY0hW4lU56VPhxjhv0XzyAY+ViZN5jg3iFZMdouQkzxrrv
         Z+ukxLO1senG2GDnKpHSdsBh4+I03wKSv166E4SgJj+y79vEJj/eSRz6ofqdkuorgcZP
         H/Qw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797643476; x=1798248276; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n865b+71YVVT1YTqVzCohCjvWMu2uhM0O9yEJwdzfPI=;
        b=LoSgCt+/f6f/wNpsUGSUe+Za35IlaRwX0F5I7U0JCmWzWAywFsai6MU7JbXmyHylgS
         5GDOncAsRwkTG2/vgFMXtjo7DOMX+8UoSEnq68/ubA9wn2T7nXfmr9qJ7sJhuBXoKehy
         3QhoJjyZ20pqIpPpGdZK1mT88arPp5LCGnXGe5Kyy66DCoiwcHhokXH/peHSfO10S/Vr
         ZQxZ9J/WcAenrVaBfgba+dRaJXWquJT0wPxeRXCP3WDrFn4CSZfNvLWW87faT8nKfrPu
         YkWcoTjS8bTW7lWVwmSYcJAUiQNcb9vv1+9NCa9t93MyQyeuwfUBD9d0Cy08XL8cowiw
         GPlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797643476; x=1798248276;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n865b+71YVVT1YTqVzCohCjvWMu2uhM0O9yEJwdzfPI=;
        b=OSd9TSX9avMObH9Sj9a1ZfjaAd3TjUnS6sRCX7hpJsWlE3DJKBldPXp7tMeexaJKtW
         fIDrN5k5ZYhyASbdN94JZYvFqQ03uFtgn5rhd/oKReB9N2wsA4DnnxQw0e69O6InMDGN
         atb9g1lo18nX75dVo3b8SXMekvbnKOSVrPUv5WfdUK22vIbpxC/pqE39bmGAAp4OxUFF
         iDMoZGx9okxfiJT3k5HuykzdbvyV2nvywNiWSPll/Lb3mkqQvZghXucc6bK8+zJtm2nq
         7jxY5YF6TrgNixf3yLFXp/DvepQn/oBHPKG60NzIUCV7I3wMzE91KsOjaKniwtT6iFpe
         B4CQ==
X-Forwarded-Encrypted: i=1; AL+hErEqeDQb/Jeg2CpOCT1p5kgR8s4OSpTmH/BUNMSLdhtRHlYz4Rr0Rx7ObZBhZIFI3WcRC4Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtDIu1/ZI268MJ6F9ZJJj5MCietKTrhn+NB1cPFlMseX+ksPa+
	CCfeSWstgET7w04fQ94h0i6XTiqU40eXMB3fI22gj0sbp+gLC/thlSXfLf/0WSi14ffmNNi+b0B
	d2mjjYuRmI5BzTS/Tbq+BG0qScEdwUiw=
X-Gm-Gg: AZFdTZd+iLLeWukuyzZl9gwdwCF5rWkyBOu3DwYBTdbvpwYmG6SsiEEkZxzix1LQ67p
	d0vUSk1nSZWiUsiq8v/ErTgNwh9ni+lTrG/KSbIi0lZsh+k0dvzSSdNmC6sJLn/wjPCBodrq3Pe
	dACk5pCvAJXrGiemLM6LG6bv49cDHcMskukCOv8FvOi4BNSUsb6Q2CSbrClzRvbMLeeGdqGfoJt
	+d7BFuGLIE2V5qRCwDfxjDH26E4OP+SWXY2Y35I77RUzicx6YvXJJuVHqzuYUlUdxnfJVczMc/g
	F7AII3kiIAkqQhKoOzQxLyKrOIsZ3dLaxwshjlR3Y0w4pAN755YE4lj+01EQQjyo3B+KWs3hbz5
	iG6GMhSFef8NMA3ayAtN5xoB6Q8qxozrrUhqAWdY+5Y8FnAqQfpnTbcijvznt+GBDaxi1U4o3z2
	3tu9p41WUGjwyQYQ==
X-Received: by 2002:a17:902:ce83:b0:2f4:d8ad:d2e4 with SMTP id
 d9443c01a7336-2f58cfeca5emr1624625ad.73.1797643476366; Fri, 18 Dec 2026
 17:24:36 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216200009.99151-1-alizademhdi@gmail.com> <623c31de3a0cb08bbb168a2a44009b9a@kernel.org>
In-Reply-To: <623c31de3a0cb08bbb168a2a44009b9a@kernel.org>
From: Mahdi Alizadeh <alizademhdi@gmail.com>
Date: Fri, 18 Dec 2026 17:24:00 -0800
X-Gm-Features: Aa3M54pay6-47-EghxIzxOZy-VQ-qchV9DY12yB11ffLC88MNC2Wa8ne30mMzxs
Message-ID: <CANes_h+7enq2AeyrXCcs8+LkgABwS8dE85csvBKHJntTDR-9SQ@mail.gmail.com>
Subject: Re: [PATCH] tools/sched_ext: scx_simple, scx_sdt: Clear SCX_WAKE_SYNC
 in select_cpu
To: Tejun Heo <tj@kernel.org>
Cc: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Josh Don <joshdon@google.com>, Barret Rhoden <brho@google.com>, Hao Luo <haoluo@google.com>, 
	sched-ext@lists.linux.dev, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Tejun,

> Wouldn't adding a comment be enough here? These are example schedulers and
> don't have to be fully correct, and it's more useful for them to
> demonstrate sync wakeups. A real scheduler that does sync wakeups would
> need to keep track of the tasks that can only run on that CPU but aren't on
> its local DSQ.

That makes sense. The pinned pipe numbers in v1 point the same way:
both samples did more round trips with the sync pick than without it.
I'll send a v2 that keeps SCX_WAKE_SYNC and adds a comment at the
scx_bpf_select_cpu_dfl() call instead. I'll do the same for patch 1 of
the flatcg series.

Thanks,
Mahdi
