Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005842;
	b=KKvFYSkv9za2NmG74wdyiRPYXNuGySjzWFPgc3XXbuLV3r8zFkdPqaPfs1+cpaW3US/l
	 QX0sjag3Yjypqi5FuA5VZ+cCM6xlfb/3RVoww2XXzDMO4gRdJzflGNfC5avfmfOUeED9u
	 jh58FoHCeq0m9yEQDo2ayH6aldyGEgCTfgiej6sVd6cOAifvud0yk8S4I+HBgvxAQb1Uo
	 8l++fEBHGhFw3FqbUz9iWxh/vsDOTML/dNBsOGr5SQUBxHjdMhlV9nCPv5z4nJWYk8yGA
	 67j24kkRJDnFgh4uC7QkzcwoTUlfcjlUlSFFHQ3xC8c2W6tLtn31pMQwXmUgJERaGvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lv4Nz0l8xWTBwDvEqWtc5x+W2ZLW/8pYDlNO2BRAunA=;
	b=CO24Edq/L2Je1g125J6TmvLdgd03V95zATJV0W6Mf4NqoxeuwCWwvX8MoYp0S6o3PLm4
	 GzzIKYF+Kes9EhjymiarmA3nM4QxbiJe6AX2+jiqYx5/gA7Ntwv+DDFD2JFyk/ZlmbWmV
	 hl37I1crJlL1fHTyjUj5WXcg4ZpbV/1htaQ1dVVKFXc8h288+7Hv6FgwY+M6kdU9DIeQa
	 v5r7mtL93k45ki993RWZbTUXW8Q3FfHM14/jX6XpkA7MfGLGL9gIVhhRNngKCXT7tnyiR
	 3uSTEgxMuIM8pagMT9/ssCmrQi0XRezXFyBprN9P+lDbrPoey6mNbr/XW82wxNYp4Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rzgq+P8q;
	arc=none smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6420A606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 06:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6420A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rzgq+P8q
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-74ab99038afso1169075137.3
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 22:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005841; x=1798610641; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lv4Nz0l8xWTBwDvEqWtc5x+W2ZLW/8pYDlNO2BRAunA=;
        b=Rzgq+P8qlzA4FT2BjwBwUu4+sc5OEvng2HlRdNU5ox/qEEKaJ51SDqtfyqlpFADav/
         ZtyG0iwGm4W0bwNccbUeSy62SuU6j13ooTKzX7wP8kMzrmMvkHhdeB+yZxWcmjTlZP2y
         jB+iy2MQelokUDiilJrZgI4mZ+MEp+dnFEsPz93KU70B4BUijlKX5I/MhoDcKK+XzPXF
         LRFlGHewkcwvk2dr/3/beQnlskxaIhhpD9CjrIT2xDiRAq8LBsQqgwDX78dvaU6tygdf
         PSPdRMspqxzO7WC8om/1OrD1gOextbT6tgRtERchMSt1RdXkKCayu9F50Zz3vR6emvHJ
         FXiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005841; x=1798610641;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lv4Nz0l8xWTBwDvEqWtc5x+W2ZLW/8pYDlNO2BRAunA=;
        b=rOzdZn7BEwzdxs+yOhYGfIPPK0UugEt2G/NPTWNq/b/Sxc8K/VgzVca/P95t0tp2Qt
         ipRz5W6BHw/aW1u+wBPejiyOPfqZuaGn70ZH1LThI8XBLQbplx4jHDOgChXeYRA+TCS3
         Rgozk1MOhkkWiYAehKnxM3CTBtovLd8JkAlWPfgsQUg/QQAw71eaisB96j0m61lCsanF
         nWxKb2tff43BoPlXiw9ujov8AYHOcy3HUvNmlY8hDAdWJRLrlWLYVFJVUvisOEN0kEvo
         A8/VLZDZExKNCDzD7dZ0IOSfISaweDn8mxSj9L5usml41gcE8BFc+yaabod3vkkFzVQD
         WYeQ==
X-Forwarded-Encrypted: i=1; AL+hErEmkgyM9Nj3x2B5F7ApMVRS5Y5LmJUI89FzGUuVSIp3MMO8pm9y7RQv0DziaK34b9SZo1g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmwNioXaOWj6G5CZgV2GsCuEgwVtozFl+i+Mo7sIgkLzIOYYoq
	gNjpjtwAGIUU6lli4SRuYGCxMEVF8sxQuQ7yxXCwg5DCVn6Epmh1vH/M
X-Gm-Gg: AZFdTZcwMqJhhION/9KKqfYvo224ueZ6slqgVwX1Ijwp78wmvSlvkurWEsXYPD9zETm
	ToLcDHSNlQE7OpeVPtFEK1YFaYUXGJh+Nzit+7FlFGxY99yVrk6ZDBv/Il7/3i4PP4+oUsWI2SZ
	OhZAmY+aTRdHoJEEARd2tzVOtmngBSVnsQrAJCYPyqth4cC7rrMh/MkQw6J5TNcei4nn2B9gXKh
	O/C/MxlmD3rnxfrr1mvADvGXvxO76vAEqBF+odo4SFI/KIOR6em7i6s2IXjon2XbsZBsNLH5TmG
	BNC66KaHLCyb2CO/n+2c7V/A1BjdsiFjdyuSK7uf1tuOiLbgaFB2HIAzkCt80h3BM7345WyYBhg
	VXRQmmg8sXYmK4Bvxsv5coWRXhoEGiCmaYmcatAXZT/HiBlyZTQVcy3LOamrLBOocNpgjtDUIG9
	00Nxt7MlZ/3O4dyQVZVWYPv8d/EPWH2C+rd4IF+HA6YXpJrljhDtmgljjZHLNXCMXwgtTrrEN83
	vZecO+pl8HRNa5ESzV9g4lSOJlRNFAxhILoJ005maxk4t0RGDJiHJqHsDmfE1qAq5XvYspAiUgy
	IppVgGYnhPI0Enf1vV3F+xxUeMV2uY4a/g/vSGCzJ3GdB3EGCgfoo3Rm8o2v8Y+NWLTS5mMyZZl
	vnqH8p2yzkq2yWvUEVE+3lW7AoCMPXGiN1BuLN+g9MwM4wkHC5KBnITZ2q2W5vJaiIC5rdSECQw
	==
X-Received: by 2002:a05:6102:9d0:b0:7cc:32ce:4c5e with SMTP id ada2fe7eead31-7ddc000812amr1797155137.16.1798005841182;
        Tue, 22 Dec 2026 22:04:01 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9037a9e2sm4255573137.1.2026.12.22.22.03.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:04:00 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 22:03:58 -0800
Message-Id: <DNRVVJ4PN2YN.3STX0JYHY5Z1X@gmail.com>
Subject: Re: [RFC bpf-next] Read-only BPF instruction pages during
 verification and JIT
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: <sashiko-reviews@lists.linux.dev>, <sashiko-bot@kernel.org>, "Jorgee
 Kratos" <jorgeekratos@gmail.com>, <bpf@vger.kernel.org>
In-Reply-To: <sashiko-outbox-285388@kernel.org>
References: <CABFT46b9QZ28K+sUxbgPEUQv=nkH5xVN-LppZGT_zxvtL5E3gg@mail.gmail.com> <sashiko-outbox-285388@kernel.org>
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

On Tue, Dec 22, 2026 at 07:25 PM sashiko-bot@kernel.org <sashiko-bot@kernel.org> wrote:
> Will insn->imm = BPF_CALL_IMM(fn->func) fault on a read-only page when
> reached from the aux->arg_prog or call_with_percpu_alloc_ptr branches?

sashiko is right. This will crash in timer selftests.

Jorgee,
pls don't respin. We're not going to complicate the verifier and
slow down prog load for this kind of hardening.
Whoever can overwrite insns can overwrite the verifier state or
the JIT buffer instead.

NACK
