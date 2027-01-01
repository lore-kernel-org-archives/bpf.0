Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798836146;
	b=RhieqrDB8wXV8rlyr64US6Bk0WJCOpjCio1wo06oKW3FWrVVsTOS1mFyij3yZpLcaS9/
	 jvWaa+9O31HHf1hXgG0p5Loi91B8i5FAB77GexJnrKiRqR2Gpgg1LtilZY+Di36fw15WG
	 k7TgQKYwIAv1sApQVK1aHI7NAfbyEzbP3kyiiaTth1twqrNA36wBNhxZxFDe4fmF1gbbu
	 2+eDXPA4Kdh2HmvMKO93ACd9CLjEioD8b0c0Xm1i0x2TZtDmFg7NKic/rPS/8rQrNiHEX
	 S1TnBX65nuHm4nE1gA3+zOHNs57cqycL89N2QRw40MhlDpCJY1T+m967sT1VaZbaNCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798836146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AUJolgaQRyGQdRKYBi8mDrUIjOfnNfr+rMIw5Pi+Th4=;
	b=CfPh9rPZb8ImG7KXCInyxScpwJbPZpOZeIdg/XYbkNQeYqVY17biTALbVQA04Tpfd6y3
	 Fi7jzsImdfwYOJz2lN+pWL6HZQqr6QfBKi+Fe7XAcmOsChpczAuxoTkGJqZuJ+lgOhExa
	 avrCIcDjEbQ4pXCL5gToFG4wO/jiALubmwhaqYYnkT72PWk4FO5qtX9aUwUJr2/WZjInw
	 avf3Id3I06RU7Zx2WFFON3G9ye6U+c0ENAzUh6CKBC2ZWVFMwV4EAATGUf/ChXHrAWaPD
	 oAVv4A5LQaCCbSmQ2eDw2EsTH0NzCbBXjT28/xDmVld4cLnYkb8XlT5yk4Dlu9ZYAqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=anyfinetworks.com;
	spf=pass smtp.mailfrom=anyfinetworks.com;
	dkim=pass header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=gQkPGBE6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9589B606A684
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 20:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9589B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=gQkPGBE6
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f17c2d9918so7940658e0c.1
        for <bpf@vger.kernel.org>; Fri, 01 Jan 2027 12:42:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798836145; cv=none;
        d=google.com; s=arc-20260327;
        b=kcqxOEO2Ib73VZBLvh222erLLWiGVHyvMDQatQ10qoh+aa7t6RzZa1d/xtZrIiJtO9
         nNkI+orziMeLB72mE9TR/jxvatlgPCqYV+talWqpmTnJ6pFfwlxkrUM+cLyG75f14eWS
         ncvpochruvwuTT6H2G2vmMZcky3Plm5UFHzZpIUPKxuIozZ1GVKJ+uCboGXQcwzK0yfk
         uThifh0WN1QU1xxLxo1Nhqh3fOXH2wBC/Zdqd6Y4S9h1GNKdWTSL3fVNLKv14Or1ggx3
         2z+lxvxlCmNL98lhSReWOnM75xX4hqyCN781gmUOBgDg03x4SMOnjyF1ph4bI7yipfRs
         gTGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AUJolgaQRyGQdRKYBi8mDrUIjOfnNfr+rMIw5Pi+Th4=;
        fh=shJylSBakIDmLIXQ0ppC31XIEVMvsktHeuTHI2lNJ4M=;
        b=Z2xx5LrSRes5qsVE8SaKIAYyoYASE0fV+8DhIwB5VoxBlotafGt84B21tXgOtngdC2
         WOninYpDSMKcNcCq6/H247TflXwVotkEvEAmWiWNE1yZrE1pLn8UygbDLq7QrwSH3pM1
         ll0CWU5EsFzEhs5KT/3LM/+4mHKYRt9b1X3grnW1WGvF9hQcm9rsTqZ2lb0uIdcCgO04
         eTVqJmgOrtdbmWeNqlwQGuemTYCQnpJIb0ClhNw3/Vpqa9ckzAqdLXMaQt6xidcN5cp+
         nuoS91H8b4X0k25YR03XJKiOmQc5eeYszQf1JyaI0NoaiWRc+bFYbDD8XF2bknkR650c
         m2Yg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=anyfinetworks.com; s=google; t=1798836145; x=1799440945; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AUJolgaQRyGQdRKYBi8mDrUIjOfnNfr+rMIw5Pi+Th4=;
        b=gQkPGBE6I5obm4i59a23w0SjqLdv0mcY+dLjS3A8w0OprHcFt7WLMKBNnLG1Qbn5BT
         miLy6CEIoJTW5xFP1ToXn+82/x3skG1L9HRByZ8bAWe/Vy6svRum6gZ0v5RW2xQFJfV8
         1vZlfIHrpzPs35NJEz6Xydd5GVBFM3ierq4kB18KLAb7Y3R3tZCxR/1GEO0s2+arTGNc
         3pNTx6qWSlp7nx/niC5PlJ4xZ+HzXrzNuqbSQOBczHR0/fTbQLsJNzzWonDYgM65BqAL
         r0y6rVIa5Qh3xu2DXPHFKeWzaUwEID9XDLnxEFvdKZ/qjnduSvW4q3NZLHPBkw7zfkvi
         17ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798836145; x=1799440945;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AUJolgaQRyGQdRKYBi8mDrUIjOfnNfr+rMIw5Pi+Th4=;
        b=UJ9xaj4trTU6owocDnEZaCcPbgj+Obz29MiQyQa+5mj0C8Jd1W0HfAbEQWoW888dfi
         +YSPEAWMQ5gSOIbSKi0FyHQknQPSvMlYXKNN/W1JW8s604RdAgvtlkbUvy/W14QmQqWt
         Xx0BVknFAt4PiYeYRs2BdqSGrmukZ2Jpz5Y1eJqLDGoyMo0AhuFw8bFvlZDoNwexvR0I
         VrD+nAcUH+nuuLseP+naQlM38gf3zuw8G0CSzFPN8Yk0XUVF2oiT6IU1sIHT6E5xfcsS
         i+9DRWZMJV5oxtR5SchFuRNLZwKyZO57HU5pWqZ7UEJL6dL1A/Af2QQ5s7aWiT20SLMo
         viOw==
X-Forwarded-Encrypted: i=1; AL+hErH0ykXmBHfE/cfC9QTInJIiB7LwxBNMIIV2Q84OCHM3V32Kv739QEIk1bTncqNhtQn+WF0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbZa9a0zv58v0XPsZIKlZAQqNDE1cvJSzbthQllYbdfVhoxv2L
	9Q9EgcVyt327pXBdXv+vn0jY2iXTAzPL6Fnlo/Fx7hqSuOWm/epSmdplqFOs3Dk2DnMswCkzOV7
	M0I0T//XLULMdjm0IuamzQnUYRT8A55Xe3FI2av9aRQ==
X-Gm-Gg: AZFdTZex7NkmjABb5NCGQlniKDM5kv2koL/fj99KbRHQJMtU/enAh7SS2mVg28k/Dzq
	KaMgUnHB3CV23zrDNu95XdZAdHnxDqWCJFtpcfLa0AMgwXZ+tAWLNxBPW2X4kG7uQ0by9/T2IvB
	BEWqugfOh3U4t7+tCsMfQ7Uo9LAI+0+YhJiM0Cm6/spNODwq7KK0DbdfzlNheUOqBViEnZIEAi5
	mzK62EgcGsUd0M5RI54cFvBS2QY/I8IOmDCgzN7Ae6iOX6Whx0nvTxhRdu+ybaGucv31FC96Iep
	ZJ3w7rdMrWT+cWWS+ej1o87YHJAeoR/6Vgs9HvtxfYKBh1NlqyYCFpykyb3ellLVhiFMZjMpuKC
	+WhAbXXfD8jHYvr4YDEc63qIDlBH6i3wl4B9lssTDNyIrf+uUoZeyBSDOQw==
X-Received: by 2002:a05:6122:45b:b0:5f0:2b3a:3882 with SMTP id
 71dfb90a1353d-5f1f2416877mr4908233e0c.3.1798836145648; Fri, 01 Jan 2027
 12:42:25 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229193312.1130089-1-utkuerol71@gmail.com> <20261229194206.1132404-1-utkuerol71@gmail.com>
In-Reply-To: <20261229194206.1132404-1-utkuerol71@gmail.com>
From: Johan Almbladh <johan.almbladh@anyfinetworks.com>
Date: Fri, 1 Jan 2027 21:42:14 +0100
X-Gm-Features: Aa3M54r31mamS4WQqnbQtvqQeZ7dvYDqhEPpxLVtrdI8EgjhsWNJ_VaczyHbII8
Message-ID: <CAM1=_QT8HVW4yBncPb5TfQ76tsw5S2T5kEyYvOF6CBfUVa6w3A@mail.gmail.com>
Subject: Re: [PATCH bpf v2] mips, bpf: Do not count a NULL-slot tail call in
 the MIPS32 JIT
To: Utku Erol <utkuerol71@gmail.com>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, paulburton@kernel.org, tsbogend@alpha.franken.de, 
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, 
	jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, 
	bpf@vger.kernel.org, linux-mips@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 9:59=E2=80=AFPM Utku Erol <utkuerol71@gmail.com> wr=
ote:
>
> emit_tail_call() decrements the tail call counter and writes it back
> before it checks whether the target slot is populated, so a tail call to
> an empty slot still consumes one of MAX_TAIL_CALL_CNT.  The interpreter
> checks the limit first but only counts a tail call once the target
> program is known to be non-NULL (see commit 3733f4be2870 ("bpf: Do not
> increment tailcall count when prog is NULL")).
>
> As a result, after MAX_TAIL_CALL_CNT (33) tail calls to empty slots the
> JIT refuses a subsequent valid tail call that the interpreter still runs.
> After 32 of them both still run it.
>
> Keep the decremented counter in a register and write it back only once
> the target program is known to be non-NULL, so the counter matches the
> interpreter.  Load the program pointer into the other temporary so that
> the counter does not have to be read again.  The same problem was fixed
> in the s390 JIT in commit e4094d56c559 ("s390/bpf: Do not increment
> tailcall count when prog is NULL") and in the powerpc64 JIT in
> commit 521bd39d9d28 ("powerpc64/bpf: do not increment tailcall count
> when prog is NULL").

The 32-bit and 64-bit patches appear to address exactly the same
issue, but have different commit message titles and descriptions.
Could you submit them as a single patch series and use consistent
wording? This would make it clear that they are two
architecture-specific fixes for the same underlying bug.

Thanks,
Johan
