Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022913;
	b=pDhZIlA7OW4LizKHVceJ8B0TauoR4KHq+Ap6zzmuboczpfuZmpJWUo2BVCq/k6L/Kwd4
	 c/iRn/fUIxj13atz/GrdpaAPGQXtSzMapQIiszujLk44OINcAKJEqIqEX9qjniKnD5bvJ
	 R7kNYG4XjplhZ1V6FZ12Emsd6LLBXJjoJCDK++cV6V7G6ef1FV/BV15A/ynrHeZ0hGyyq
	 NMHgvuAoQbGG+fEsOoOvVYc6uOTLXVeJkXP1pkVJqCYf0FTRLjZBE2YFX4XF2u1r+tkA7
	 q+Z6u4JdnqYsTGjDX2Aw5uRd4SHugfeYsThaEqDeSrpvIT3ryRKwhPBUUADAcsqd83w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=nTKwHOTw6KYIUHvF8ALYcYh7ayaT9JcO0TL/7ZlORvA=;
	b=hh/JAbwaBjhP3aLby5JeyrHkMhYhG426eT/YSgUmW4viaTOq89fn3JhkAVYCm6JYALWq
	 Vkr4S3rKS/TI79avtJMtg7JUU0fSZQsXoSm94ABHI5MMGaEn/udtKbvklTyds1/fKfGqm
	 P2Jd/A+85akFQ6IQY0oeAZkxcQUaVSokUnRFe/WdgQFHGssSvOaQuGrV8a1Fw0P/QOJVE
	 T3pGGdJNRVB7p6uRQwgs8URbf/5Aeo+9H1/iw8G9eAilPVzJ85YrOeP9NxbYC0/++SNuH
	 xcLIB6cPnuYs2Teq3aI9CTBvT3DTUkxIm11kiRS+LK9pzlFY/xpbv+J148Ut2Gk0b8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZsU232lV;
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C51606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 21:01:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97C51606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZsU232lV
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f01ca4b3d9so460057e0c.0
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 13:01:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797022911; x=1797627711; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nTKwHOTw6KYIUHvF8ALYcYh7ayaT9JcO0TL/7ZlORvA=;
        b=ZsU232lV8NfDGUQX03V96IyyLW98rOM0lxhCXPnnwC0MGILjYiRwv2pVpdnKI5CLPz
         ikkN7JnNNIAY6zyOycx4EcqvRT9WKUTxkPBXJNci82fE6+UJOvyNXx2uLaOzlfxbsO6O
         68Mi4+lQ1XSxqbVs/lpDUfXxMMH0wetXKS+ts6TSSUH/ssjk+M4wPR7256d7XmBf7A7Q
         qQbD7njhTNrKwKPNuiwyY4iAPeFYjZ0Leo4o+onnEprR4CrX0+BQ+QZE5sQswwbCzpd4
         i1/CcnMETRJ0k6jqE99NXb3SS8ZlzJkguw+1ixH0GK0nVKobjFoKk9mWnvCp17O9huSq
         auEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797022911; x=1797627711;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nTKwHOTw6KYIUHvF8ALYcYh7ayaT9JcO0TL/7ZlORvA=;
        b=OC8u42COX7u66Q32yea9Ji9SqnXyLjDFJuV5yWM+GymPfqey9qgfPTgVqx5AAC/m7W
         A+REs4oAIUBve9V8PV3AdmRrrzJIsEcJ/RXo/g9eH5BWMQ2f4N5NICeLDtaS+T1KTmJO
         obyBTUIvgm0BmXdeZIvfCB5LQP+F9hWvhkgsFgll9XIftkhmBTqXrHDHgbXOWH8YdvtJ
         bDA/V6DBq5frISO11DWDMuM6jGSgeaJbbez3JY+NKY8laPSIAg3wSyk+ERvSGqbANXO0
         AJ6JwuUCC/PTPYj3JfYuAdR3hbyFo7o5xna21Xku/2wqUnVGpiSi+M1unFdv4hbRxsyF
         uJWQ==
X-Forwarded-Encrypted: i=1; AL+hErEBN6x9/FjHYHnjQDwe6YpQ3VZhU/GGFbxdJ1L41iigCVvIwIrgH33zcVvo12zk75w1Q1c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqt9Ehx2cB0iqgwuJKS9gFS1n4ektAUPGFJwSP2rHnnoNp0Nwx
	U2/ntkC3ZgymxtQ5WoNJiVfJOCNbb4P/4XUMb2m75lkpkwjS19eclZRc
X-Gm-Gg: AZFdTZcezx9Ub6mkO58FwLQoGgizo70rj2wE1aspfTClXOTlGkw6b6Zkp9N9TKG/pov
	TePoRx7y7WiOBWou+6Cxz7tGVR5XT8njJBuGARCxg0SUAkmTF3KrsaYDooVZ07cGaYvwTSZiFHV
	01kOODed8H38fXQXF6jAdLVKGVdSZwCYSdmERzOxTk1exwbNR9SqyAI4JNnCSLv1hnktxmU7y7x
	BJ1dSBzsmpEiQSFHG58owZQx4+E4aGSKZVDbD8yij4JKWg8hLmW/Z9uGz3/zYotg7sJyWXzTYYh
	IscyKtaeatscqv1+ujh1HZLwmGr9Rb02Pb/vH+c+zKVGZt18DCCdw3YLNADskU7sIsIOEYz3J/N
	4FtvFiu0KXxJ/K0UpKvnz4u0XoQvrowiCQpz1mcJE7s4KBdkhXMa4/giQg/nykMmzest/KzppzP
	TDYfYdKG9gBP6piIhojkpBhpL3yb6oAcBq515G5cKmSVkf6fbqOYHqEGNNDKXpMQp2M7nFfsTM8
	YgyhXCKII+CQslho5emHk1vqub7egxaWIAGGF7p/SiFB16Rrw4pAyAgMPzCg1k1cgsXDdSgjbLs
	dNX2RsY9dgLb5pKFzRb/QFuoOvP9w0BQBAKRzQ5r0C5FMiq/6rf7ExwjcCbaukXTE6zWebKAQs0
	D1uWBbEqfQHtvGkJ2SEmf4nJspgJD8qAWPw==
X-Received: by 2002:a05:6122:6081:b0:5ea:d14a:ef8f with SMTP id 71dfb90a1353d-5f0675aed35mr3364844e0c.4.1797022911361;
        Fri, 11 Dec 2026 13:01:51 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17c647ff6sm186960e0c.14.2026.12.11.13.01.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:01:50 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 13:01:47 -0800
Message-Id: <DNI7GF67S327.1HYJV68UQ23MH@gmail.com>
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, <bpf@vger.kernel.org>
Cc: "Andrii Nakryiko" <andrii@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, <kkd@meta.com>, <kernel-team@meta.com>
Subject: Re: [PATCH bpf-next v2 00/11] Follow ups for cancellations
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <cover.1796973424.git.memxor@gmail.com>
References: <cover.1796973424.git.memxor@gmail.com>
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

On Fri, Dec 11, 2026 at 08:03 AM Kumar Kartikeya Dwivedi <memxor@gmail.com> wrote:
> A bunch of miscellaneous fixups and improvements.

veristat shows no verdict changes.
17 builds of bpfjailer and krie progs take 1 to 29 fewer insns.
One selftest regresses:

  prog                              insns                  states
  --------------------------------  ---------------------  -------------
  res_spin_lock_test_held_lock_max  30645 -> 47714 (+56%)  8817 -> 13354

Its loops hold up to 34 locks, so I think it's patch 11.
visit_refs() no longer fails at the 9th lock.
I think it's fine. Just flagging.

The original series also has a kCFI bug. With JIT off a cancelled
sched_ext prog fails the type check of this indirect call:

  ___bpf_prog_run()              expects u64 (u64, u64, u64, u64, u64)
    bpf_prog_report_cancelled()  is      u64 (struct bpf_prog_aux *)

make bpf_prog_report_cancelled() a BPF_CALL_1() ?
