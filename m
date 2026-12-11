Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962947;
	b=oBHX+w576M+y9E6oz2dKNIs4/8mslDJr5MJJ/PnBxoHToV0PPX0lKYQHCjr1DfZBXu9w
	 +9OE0FHk+oV0VWPaNrnls2lTDEaVe65Ex0NnsQ1h5ASitf+JIf5alr8CaLBCA3DvkwNZx
	 drBde1MsU6V6bLEmriegpZHWVCGyWERGcTttLuDptOk5KyHgJPy3M/BfnU3I3Q8BB2wPA
	 tqbIfumzoTKyclgcCMADx1C+vLbZduss4nGWYs08x/UIZMDtxifSyuhFz6Bpz8m0cpoA5
	 jkUENzB+xMGHJ4WyRMTeAAV6j69SjUe5FGR17nCMukXRVx2a1MnJ6P2cm6e0SRF2NSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=X7Rc7l1+f++2SlUcYMW72BDE/tqTiVxa3ft8LEU22ew=;
	b=H/jje/VjUWgIuPbxkJeLdcdW7yduXTnQRniLkpKujvQ9sntPbJbmGhlI6uif3RB4qO6H
	 aISM5ZC79+eJvnGL5SytReN3PURPWRoGbHpY8yrV17Iih8C7I2MjZIUj5m/32vBHV6ypA
	 hHfYPEZmNlbhkiUw6FPlhv0now9wu0GNNw9gEH03LdSPhUuabACTp4zL6sUz/HVS1GwU8
	 ZWjoePBdMbl2VAtkKQ9RdioeH0mQFB9q1cMQwmb4mzHtd4OYOJZHDtZ6L+9we+qheb0Oj
	 f6eztoJyfI2tqII4+f/MQz6+jXdgF8aIHXEDWYeWqIlc7+he/q9PKcDQypRUtcifd2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iz2INOaP;
	arc=none smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9520E606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 04:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9520E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iz2INOaP
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7db135ccd09so122529137.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 20:22:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796962945; x=1797567745; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X7Rc7l1+f++2SlUcYMW72BDE/tqTiVxa3ft8LEU22ew=;
        b=Iz2INOaPB9elBbGpkRe/l4ehsLL4ZWmWmSZGlzR9av46uheBrcFNfv0tuGXcGifspD
         xki3xWTRKAGSwot1fOVR/49CZR8ktCnMYdohJ29b1wu6MdWWWhtSMGIAdrY6ecFHTCi4
         Y/I+TraWgxF0DQhk2tming00TNUg0xxuOQtVCzOwRv/0/nWYUecKaUJN1pLqXrtMV5mZ
         ZpqOTcHJqSm0W2ntyatgpRWrnpRBA3Tuc0jbCZXflTLAkoEcCRlyIjL/IEWXCFvNds4t
         I4D4ik+0C/7lOpOtDd54MuuzAr4MtA4WqQSSJDxROKuG+XsKtnn/Tz+3ftndxB1kNxJ0
         +sJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796962945; x=1797567745;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X7Rc7l1+f++2SlUcYMW72BDE/tqTiVxa3ft8LEU22ew=;
        b=DhL5RjezUWC+5pibzWaUkc3opXCXaHMk+6RtqWo8mMp7QIfLBZ9vsi1n9Uh95Isyrj
         jl/PlfbS7q7lKFPx6PXEcdOVcYauXLKeiuEZbR5gy8ajzj0mVdP93/5a3y8fFf64WaBA
         J+21nEfrxrHtJycHgKO4tHV4MCB04EK3Xvev+XMTJxV4GWk6wtkdODzdbrx97+8em4Od
         CitMKmjEgQ1zQiRt4nGmIghGQZV0nrsu7eu2YhLhYxUzRK/hUQ1qZZO1WSunymugQFm/
         Jm3/rSaM6Sjvmw4noJTszKLl5W8CIWYlvPnNHALenZtuGpnedZ0nBs7z8bOUnFfngAbx
         ko+g==
X-Forwarded-Encrypted: i=1; AL+hErFshvPBVGH4O+hccR+eWf/zDo1cBcD9f4n8QvKSHudLpcdZhD9F8zZlAoqykHFma/xo5e0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjU9jiAMVM+sg5wZsfDKSNdXr9owZ7NqWLIfk9MObEhmWx04Jp
	47KFzjYMaeLx9YhyoPKQxzibLrRbIhz2ZEjEeyc8KauEdOtGA7u1sHzP
X-Gm-Gg: AZFdTZd8txht632j0JoXAOo+4i06wTE7/t5lp1QrGHGS765w630vGzF/XR7bhCWIdIh
	/M62/mGO+RWCGcKIkaKQIwDKGoVk8hkSSq9dKy+CYCGqw1vM2mwpc4c9DYrCW56Hqh3Fskh0RuW
	qhLA+8iEv3IJzM84hSOiC4XFEjQM2JcqGq72R3Z2pLVgh0ri/DkD+xmXmA7lFAKpRGt/SWalXj+
	VhfDE3cR6kk8xlHU1CXomPeiTGnyYkTOwEZeeF0B5qkPMJtulXCq0HSoB0rCeXqpw65EUDxJ8YG
	vCKXuXNbbqX3cXxRr3x9uizJwVnSoAEg+ihsOHRCdi8b98F+nN9B8rSmvMr26l1fMK+fJBlsHtk
	iBH2OVGSZ0zgLpAQrney+p6k9Lz4y2gJ2cGlOYrvk+oskyXSGncFZ8i+gyBhojGLndQd/zxCwtq
	X7ZdJhaVmiOiRjXnh/brXmMTfbbHyIkdlPQyBZOvWNX+XcGMqalPgD6jI+I2GICxdrLca7eWFSq
	1qKoj4PGQrR7f0R6jGrMKanWNoOJxXLm+XtrnUS4zpRZctvpPXD8nYOsLZxrjvlCKhrraco7KOz
	RAXqPQWpsWxfEJSD0Lj608e9GZV6pYNj5XxrrqQhOuQtn3y+7+hTPWwjAiciyxVVT4+vaEd19QT
	SPwpEGIOsplLOfctKtXJdsYwgZfZQHAg+8o4=
X-Received: by 2002:a05:6102:e12:b0:7d2:8999:7393 with SMTP id ada2fe7eead31-7db72d7741dmr1194981137.2.1796962945399;
        Thu, 10 Dec 2026 20:22:25 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72e4d60bsm576996137.8.2026.12.10.20.22.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:22:24 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 20:22:22 -0800
Message-Id: <DNHM77LQM2YG.39LDH8WJ0AC1@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, "Eric Dumazet"
 <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo Abeni"
 <pabeni@redhat.com>, "Willem de Bruijn" <willemb@google.com>, "Simon
 Horman" <horms@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Shuah Khan" <shuah@kernel.org>, "Jakub
 Sitnicki" <jakub@cloudflare.com>, "Sechang Lim" <rhkrqnwk98@gmail.com>,
 "Michal Luczaj" <mhal@rbox.co>, "Mattia Meleleo"
 <mattia.meleleo@coralogix.com>, "Kuniyuki Iwashima" <kuniyu@google.com>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf v2] bpf, sockmap: Disable the stream parser
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Jiayuan Chen" <jiayuan.chen@linux.dev>, <bpf@vger.kernel.org>
In-Reply-To: <dd5c1c7c-354b-42ce-9e71-25c76c044a75@linux.dev>
References: <20261209094532.72177-1-jiayuan.chen@linux.dev> <DNHCB1ELJQSW.A9T0VTSJJKCI@gmail.com> <dd5c1c7c-354b-42ce-9e71-25c76c044a75@linux.dev>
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

On Thu, Dec 10, 2026 at 08:11 PM Jiayuan Chen <jiayuan.chen@linux.dev> wrote:
> sk_skb verdict and sk_msg have real users, so I'd rather not disable
> them. How about disabling only strparser here, and fixing the bare FIN
> case with Eli's patch? The rest of the table is not strparser related,
> I can resend those fixes without the strparser parts.

Can you disable most of the sockmap and keep sk_skb/sk_msg only?
