Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629393;
	b=ThjybPGbh2CzrkYQE4MW4djGecKH40Q88Uc5axqX68ZPwphJF0nBAqGtw4rjU89PJNVq
	 TZDOCE4DUGj+A8dbr1Ge50g2kOHwrgL7kXX/VFiFN5gn9oIvY5Xs7F1+rxGIiEGddv2Pg
	 6Jk4OTUay6mgaYlK3xJpG+5N+Azu0R8GSuDdtEkqGM0UGTYq9ni6NVu1X98w/sN4ZZysq
	 lCyyfoIPRC7u9B+lQr/Hvsh5JMRm/hOHiseumbbW+sCW+xZ9wFiWhkbs2dxwWjAefUFEe
	 bQniVsZ78S1naazrBOJFojksmZnhNo6V+ly4fqMkdn6Lv7mXwT6nPYM6CEEpdsQi42Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
	b=sUQfXhDFwvGrm0hHabK73EE/dyXp08KEZZ1FkTG4psvHL6PWJGe08c0mOtptRCb9nW+y
	 RDTGrkFULnStQWYmj2d/duVJj+uZoQLXsczpZj4A1yxg8GYa5xBxQd169Zcx6D/EzPUfH
	 f3ergHgpRcpZGwtLO2YbIz/2vwM4StyQ9Ndt4WFFLzzGNbaIU3VMx5Nb2hdFHwA6AdAta
	 UMEZh9/25C9Rz2XCpcOinsjvhcRnO0hn6hQt/kD1VhErnQrwsPnCvc0S8B1HYI96sKlig
	 5+m64Ve0M+IIQKYsUHPuAoOT1eFPyeHIvhF0+7qDNks4lME9NhVgGL+koINIIEg2ZiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=c2IUkP15;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B9EF606A32D
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 21:29:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B9EF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=c2IUkP15
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5235be7be9so345521866b.2
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 13:29:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797629390; x=1798234190; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
        b=c2IUkP154KnygrGFg1VIxalxdOOWK7A5GXCXPmb+y5GOr5HG1wVux5D4E0DERXOAW+
         n03JkAm4NjI4cbDlYd1aGsk5WMjgpFqkELLG/LEWZ37YBxaGtZ7p/MQefLLC9CRRG/8Q
         xH5qXDwS5W13zP5hAYpflBBoIinfKQ1L8zEBs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629390; x=1798234190;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
        b=pONrGlylSRbNbDJLg6ZefAZlX1iEWPV/+wcqHfWZ0gKMtJWOKeBULRvKbxgnYtgg/j
         0Wt8sghUOb8Ik8hb2+gG5Ab4YTUwPwA3xrUxNzKOoe0BbxucO+EmxmIMVEf9cT48Drs+
         0zpNq9roWm2jD1uNxUqcTcOHJSTcsELXe/dMRnKcQDIQRu317c0PETGLoIF69IwiZ2fv
         qFDRj1W5BNn6E1qZjC7ODjQNiRMOs20AwDt4KnETsEk2A8Ci9DoSc+jvTexXlTXYPv30
         99SpObgPozrHA+AEwcu5mLyw21oP1acs4pciZN1+IazmfBlehFa1X6cIdsEM/Ia7d0rN
         7Y3w==
X-Forwarded-Encrypted: i=1; AL+hErHvO5Qn22HGXHj0HMAaBXuiOnv907JXOukUEW7bHvHcB4g3VAf7fg7KxEnhLMfoTJ+h4T4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCC97P5/XEsxZIPIcQm33x9a549Poa4YQJ9xcBm06gHA6ZrsGr
	iUoeNQtvLwZCxbX4ynDVevAHBeWPdAgMTKgsKg6RO5Bj6uWSclQ5W38zz75gdngpGWz2JfYAcsN
	moftvRTHmzw==
X-Gm-Gg: AZFdTZep4Kk3bQ4XHrKnGX5tCior8Zup7roz9c2LVLzXhcJjlNfuM2G5T7m3gD/Kt29
	pqVrQOvM9KMRV7NGq5Zf1bBL36CwGIq/XtpPM3UBmCy6ZK/6h3TrweOX3GGkjlyzdcXdthNrdqC
	L1AUGtRdV53Nq9yl5t6jKz93eAzktj6IXewW5agx6dtXt1o7O7U3i8qGjHUwmLXjJ+cnVs1CN3K
	SRTf62T/Kays6nJZ8t3NFVZM+4WrHq7DD1Si1B5l6rzmA3yDe7brDkx1sDNqqLELEun4ZRa28p8
	Bf3HRJeiEXY8L5/fjdm6cQ+wpiybXGtvagaPs8/JvpBe7r3cEA9R/8DVSc5B94J+umLsDa/jOzh
	SlrN840MoTo5q1GktPXPcBlMD/f/DOqDf1ANMHx/wFt/ep1nFm1AdZuLKZK+RsJxZO4EPgW2oN8
	a3ZgCxNWtd4hG77K8QkFEYjo4/MI5o9fvk5bT6xcZrljXp8ELXuPKNUocRcpIDWyObW2EBlL5P4
	wG5I2mYuUGrUBr1wNXbFQnnGAjuwo+NZSL6zTw+mWYWXu78Q/6iwzkyTX9EuMLNCErSjVI5gI7O
	/gEBwoaPzFQ95SAjxo7QZNuVamW9lI1MumSxHEvdswJJ6Kl/f4XHZcSZ2HnSrceiy+vEIjPsLhd
	EXT6Ks4Xd4H+wN3FZn55D4V2o
X-Received: by 2002:a17:907:e00b:20b0:c59:8999:e7b1 with SMTP id a640c23a62f3a-c59899a2c43mr151087666b.5.1797629390355;
        Fri, 18 Dec 2026 13:29:50 -0800 (PST)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com. [209.85.221.49])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c57d02fd48csm65277466b.62.2026.12.18.13.29.50
        for <bpf@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 13:29:50 -0800 (PST)
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ee2f54783bso460709f8f.3
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 13:29:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFOpSnW468ZEOY0pMmlHgB8qVfqOEYZZRfA2EQomLfzWMaRsNZUKLB4OzeYoYxO87Y/XnE=@vger.kernel.org
X-Received: by 2002:a17:907:6611:b0:c55:8f4d:238a with SMTP id
 a640c23a62f3a-c56bfb6d884mr301170766b.20.1797629073768; Fri, 18 Dec 2026
 13:24:33 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 18 Dec 2026 13:24:16 -0800
X-Gmail-Original-Message-ID: <CAHk-=whK4EJaJQ1KbJyA0XcqAaPSOL3K4brea-aaN5Cc=AXQrQ@mail.gmail.com>
X-Gm-Features: Aa3M54oq-DiUr7NryTE_EqPtk81NjhyN9a2Qm-RbfbKQCzHEVkyxFz70_Zha22o
Message-ID: <CAHk-=whK4EJaJQ1KbJyA0XcqAaPSOL3K4brea-aaN5Cc=AXQrQ@mail.gmail.com>
Subject: Re: [PATCH RFC 00/83] pipe: don't sleep with the pipe locked
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	David Hildenbrand <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-unionfs@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, linux-mm@kvack.org, Jens Axboe <axboe@kernel.dk>, 
	stable@vger.kernel.org, syzbot+1f49e6ed8370198296d4@syzkaller.appspotmail.com, 
	=?UTF-8?Q?Ahelenia_Ziemia=C5=84ska?= <nabijaczleweli@nabijaczleweli.xyz>, 
	Kir Kolyshkin <kolyshkin@gmail.com>, syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 11:19, Christian Brauner <brauner@kernel.org> wrote:
>
> But anyway, I'm really done burning my fingers on this and I think it's
> at least worth throwing it out there.

Me likey.

I noticed one small oddity, but even that was minimal. I obviously
like the pipe lock being a spinlock (as discussed earlier), and that
nicely cleans up the watch_queue side too.

So I'm all for this.

            Linus
