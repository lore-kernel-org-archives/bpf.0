Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537648;
	b=IaIgEBhLmSM1gSTDnoCG7/0MX/NsDsP5+ogAWyz9K97mPTxPPqXebEqEuDpQNij7Ywfl
	 5TdSSJZlEhQvQ13KqH2vDS05sqDtS80vommjvq+TWwtGuVzIvy+mGq42AUOCdwECYzyho
	 xc75kiy8fN6hDx9JimP5Hcw1qekyvLHetArd1XA+dO2YQvsuMV+wb1NDAi1rLDs2cIF5v
	 Jdmc83sVzKiX7SXEY5g56JKWEaR/x9hcXUzGg0LCAHLsV4HQYnO29iZtqNHnUa+CKxwoK
	 bw7jWiZufXU6zyP25BANOSMhIV/9AJnNs3E9kVsWoNsmO4Aj9SOzFDMUQay5NNtMIDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9qP/+hUWk7Oxwt6GmpCp42R7oZDd7IFqoMdHjCyFI54=;
	b=1DEfy57p082aDDqgymzCvOdbkNwjHQhXqKpkqz+RXio6wZoroSNKPagpYfOZX+RFe3BW
	 u7eq1ov4khj7yN+A2IdBNNeogKEMRwTNNf7YIo/6XUDcUG20h4tkmaf43S/2UkdZR985j
	 kZrKg4F1TGlf9K9/aF6hNKasxnEhLNeNBJuQTRBxxeV1yP7rzvSuLQ8TZziBVDkFMQjZn
	 iZQEKwUqXLdIynYeEzak3RM4ltDmcFeyR1XtPJYwmrU4zgZ7qDf28XgsvoiQf3CuB0eV3
	 HrxGA+hAxMbYwOV7wpSjVzoK/AFONVHb/N6FV8XVN20HE9bRd8NnW3GqL8GwTMKWAOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUhh8W6R;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 313AC606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 09:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 313AC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUhh8W6R
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6d695597f12so4035590a12.2
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 01:47:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798537646; x=1799142446; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9qP/+hUWk7Oxwt6GmpCp42R7oZDd7IFqoMdHjCyFI54=;
        b=fUhh8W6RzI7fbsI4ZW8waTX0N6EF6MTTWUwg2qMSUA3l0+ikB3T2pRimoFVfx3jPoQ
         MDQBDBcK0YAd8i4aoTW5qzpDwNtGrdTzBpyuvLQjXZYGO0WKs9Xv0acI+vCTAPE9u1ev
         bmtz+T6qvwUWqMxnQ6mP7FweBiBfszwKsk+A01HJsLcow3z/phhqOFZUMX/ktOemT1Wx
         gzC+uSKliJRydUsA0iBdznUvec7+iISd569OMdcxMxeFh1k0wGiC+PzQ98QOPCEr2FkE
         UxP9EmcEwQ3FSGDVhcDZhgYb7kDz4DnNXnbSjmXRLnsDT4akQ/rpU6SjV5V2c1Pivufv
         15rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537646; x=1799142446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9qP/+hUWk7Oxwt6GmpCp42R7oZDd7IFqoMdHjCyFI54=;
        b=KlQ0qSwLHOISwnc+bp0jSEimgh/GOTZb0XX95SGz8bJyWEWTFouCAzQHpE7KX0rAL+
         rWpNZ4sPpDkG4IMl+voAmr6xJdTcKgtkyp0KyJBhip61sEGHX3accPj+hsuccFgFuoxr
         JI8OaHogufh5AZPbsT3kvK4G20zQ+5JtSYk1k6jJCGGliX+nDvsF3ZM6cobq3jWEsp5/
         S3YRCS1sKx6hAllEIZwg8aDqik1JuploisJnEuNkQlMcaWO57+J4ZDAiBxcNYkYHE+ug
         kuqBHTpIG7Kwip+WQnIXvI3a0zBw2aTRMrdPUSVF5LrcyDcbKXAW8a8dggW9Yfd9OhuH
         BZNw==
X-Gm-Message-State: AB4q+uHQinD/F5YakRzPFiMVW9lRTf+5DkcbXXrY/cqu6pM9GyOUD9dw
	KgwJFXyy7ke6A/V4vb23gSeyJ94rFDZmXHAajaP3oWvIDhUxcDhLl9HBIZbe9Mx8kgk=
X-Gm-Gg: AZFdTZePLYaxwtZG6ilPukhrCKvZFEtuqzDFx6S1rJGMuDLI5emQlBs/lAOQcnQ1Ap1
	GbnN4INH3TYOe3phoWPBN8db0fdaqmRbjUdDgyLnUQeD3bNUoLnHsrz5AiYGiJEdJqZRap5dd4k
	fcETReKdN6XHWM8cA7NZXB5ZHLU8xUmO64Gk1Ix3MvVHgfhdDa3Bz+R4u1s8Jj/d8di6AW73smH
	Kh+AJh6b9oFzmxYmqlIR4gPVdPf7WTMdloAkIW+e+PkUBc7J8zsUqxj/1xTmRIf/+GJcySnvbSQ
	ILWvAvoB2E0FK/HsMUV9+o0cnO+H49d6kfR/xHsyefiS/BYawCaksOmFzWWqpkF3S1YCypfAJrU
	seywLiLvRb/pGqTq7sLy294atBCqUeut5J7o9JhRPNWeJYDHukrcr5Qi4rLdOSPu0Am32uM1rdW
	uxgHEw8YwLb44+dg7CxZqXtaugslNCdF4quc3gS0MxF8kT/Arm96hgKdrpha3a2/E6RuTdqjTiz
	bbXumV/pHbxKgzT/6YZawADMNJBm0hNL+wYHvFHVIITiAevomwLbaqkGT0B1cSM1W0rlKyCOUlk
	pYyCAfBfXkJlGPfDFFn0oG74XfQzJvvYYmbzvmcss2tKkKCtG3urfhP7ndWpqSN3JjaBH7HDPEJ
	5zHoW0yPwkSkMxMaR7d4pehJtni7ycPmxSLVjqYULj686OIw6ej9VX9+Ok90th3UoclZ3W0gU6W
	ase884tSJ4Nv5dt89vxm38Cc75gqQad95pEZ8DqaUU
X-Received: by 2002:a05:6402:2422:b0:6bd:2ed4:d103 with SMTP id 4fb4d7f45d1cf-6d2ffabbd70mr11194128a12.33.1798537646293;
        Tue, 29 Dec 2026 01:47:26 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6dfc85045f2sm254071a12.16.2026.12.29.01.47.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:47:25 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: bpf@vger.kernel.org
Cc: linuxppc-dev@lists.ozlabs.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	hbathini@linux.ibm.com,
	chleroy@kernel.org,
	naveen@kernel.org,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	lukas@lukasstockner.de,
	pepe.schlehofer@gmail.com
Subject: Re: [PATCH bpf v3 0/2] bpf, powerpc: Fix two PPC32 JIT miscompilations
Date: Tue, 29 Dec 2026 12:47:18 +0300
Message-Id: <20261229094718.825342-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229001500.742424-1-utkuerol71@gmail.com>
References: <20261229001500.742424-1-utkuerol71@gmail.com>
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

Hi,

Follow-up on the out-of-bounds part, since the CI review of the related
series raised it as a possibility:

  https://lore.kernel.org/linuxppc-dev/1596cf168f1ad8603d53fa2d9bee7fdc55a46b2391939e37b384d1b908196e4d@mail.kernel.org/

With the fold in place the JIT computes a different offset than the one the
verifier tracks, and the bounds check is passed on the verifier's value. A
socket filter that reads a map value at verifier offset 0 reads at 2^29
instead and oopses:

  jit_enable=0: retval=0, no fault
  jit_enable=1: BUG: unable to handle kernel data access on read,
                pc in bpf_prog_...

Same program, same kernel, only the JIT toggle differs. qemu-system-ppc
(mac99, G4), KASAN kernel, unpatched source.

So this is not only a wrong-value bug: the bounds established by the
verifier do not hold at run time. Reproducer on request.

Thanks,
Utku
