Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971207;
	b=lcs3ZVAMUNUhLD6zClyAjAvciNIWHysOPHwWkcEMkIZQZyrw3az+jR6TlLOSAC9t3ALI
	 edKNLxJd0xW4/TDc//qZDPjMpJrd7v9q1KC6lzbvlqETPF5eJG28dT8GFZiBsVmP+zZzp
	 0tmmP3iH1njHZadd6KUeCRgoCFkywJrIcJDSibcfF95cle862I8mmQWc3nw6jj7aGsv8l
	 qW6eT9w/RgtTQUQvZR+G4IN1W6uiBI+2HK85Siwo4CB9nTRSkBGTb7Q1Ht33mIp8QbwKf
	 4kYVUEnG+YhjhT2wQonBGQ3kfFyBlRrV9RpZEQjQQN4BHkWJAtamuGXAXfI+Ncmus9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Fijo/me7ANI1Atb8jIwF73BTbkuhv17skukFgI02krk=;
	b=M4N00nt4XUuyxQgo2tCWWBrCxhhIyy8nZIs4ilfEb5+2okKxeVhyvuKmVWLPJlA/Exq7
	 4ywoSODsFLxRO78Ykitz9G0Va9mAEtfgB2WFMnQ1349NPGxXlGr/6r7h26+T0L1JhLG8O
	 yv+POlXJIz+n39Si4vVPfDMKVt4hlZKyBVQYPjXKCz4Sw4l9s/tAFYDOqZVI54n0/dzkB
	 CH4/IwBHvpurOs5vmftg6s6mTA2ps13RLTZN5kGZ4aQtqm46XQ1kbam7gJiPFzH7HCQLF
	 BNXCWlVJUed5HffUnQ7S6EvckMtxaGaDFUPkVzq1GWkWiErfFjpzFzNhxIFpYq6ndzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zG1HSZd4;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3685606A685
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 20:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3685606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zG1HSZd4
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c598e3634b5so237397066b.1
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 12:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797971205; x=1798576005; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fijo/me7ANI1Atb8jIwF73BTbkuhv17skukFgI02krk=;
        b=zG1HSZd4feoCY/NymYHUDY4NWq59C4KCK2bg2CkTLT7LPC1BXAGDCVzQVH9MfhTviz
         a0tpNPNKBNQtpcC5+LhQQP63wQ1w5Wxqn3jVWJlV+UN42aDCTHF5mh9BJZBkLybb5nzq
         NxcQvGwcdWhIcbsHkjDGinCbzIGOacdJr/GKrBPfSOdz22HtfoArzYOWFPfToHM+aeUz
         5i1mHZLVFkhmqTvMZM2b6cP789ANXb0BVVq51p3N9vd9lt0Zzp9hO2iUx+tQhNrd/8eo
         pdMeVR/I/OOOZF1umtb6+2umopUoUQBCtuLuDgURXoZEMTQTseiy8vl9v6WyA+Fr+f3Y
         3UfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971205; x=1798576005;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fijo/me7ANI1Atb8jIwF73BTbkuhv17skukFgI02krk=;
        b=Cb8Gp5qM7zQQH/Tzk1MtxQey3dmEWHHmGkv65cdznhzGg4McGDnbUeWWHZAkKW9lVG
         +5UQD8iFSMnSay5EnDD4u1aDH57a54KAVpzIORGqRAbIzRCR4kOKcfNoteaD9r/eRkP0
         L0eppEqFbG5euUpgO9SfHgCIluTSVXgKt/8srgvsBKdiBx4UdGZkny4z5MbMqS55ZXRw
         nQXhlAxzmJDHB10j0RpjU9kE47hn6slV+Z1fJGy2MnCgnwVE6aTU9Dvh/Yh27CzjoXz4
         FWFcS2vzibJ3Cm1anj1MA+tAhEk56gcBOToIXtgcpk2MH3O569UTthjC+L+g6vfxhpjq
         ganw==
X-Forwarded-Encrypted: i=1; AL+hErF1hA1Cvn+HGpRG7oc+YghRaxMrfsRHwelORc4IoeG7Gllc11iQCOnwzF1GEJhqak9XQMg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9D7f0WPDU6+1IkP2DWeg8pIBeuwqUiU9cML9GWHOtuS39+Kbq
	4OytkIAZ7O1DWcQnOHg2HIm8CWD477HDaAcNJCcSUwvxRQwAY0+yJGd5j9IQRfJcAA==
X-Gm-Gg: AZFdTZeRmRDBxwJh2aadyxVXTlmRs/5a3YcUtKGhvl6Omtg5QZYXJEQaDbeKTUNqJP+
	k/YNNncq/fh/6M+ewoL93gKIQXADLfhgSnoVIFsdhF4n0hEa4+zWzm5Lf/wFZeIgfpyo0L9RkT6
	qCH87fBOHybNYrruGhIluRJ5uqThU8lFifJ2IP/B4Pl40oDLtRvRGT+A04tl4A8Rs0pDiGN25vk
	xsI4RTal5fyPlbmiesnp1t1rsxh6kigyPcCHt/cjvEEAhtAJa3rOrHyO2BYcBDrZtI8ueCV0cQY
	vn8iYb1qmcGjYo8v8QEQh3n/GEDcQaZvUtLZ4eaf+msrKbEBqztRebYQPz0i37RF95i+xwcRQ3J
	FkxPF3rkJXoEqX4naKg+9m0MWmExO+mTtIoC9rDPIyQie7twefec0xpEmnqWngo47t93NQ/8Z8o
	p09XawkJ9IjYZIGjHdSwLrWyMfZTeKGNQ6MqTc/Q9jUJyfRjUeibrPObuvF9BZQaqtehYS/ta+v
	+EWanf19Xe2JyyRxlPwSVaHhfyeY+vObv8yZZ4Ozl/XFi/2vnt6RSDT1azCOB6M5sbxWS6hRNRy
	eXFY7ZM4dp09HoLxa5d6GPPJQO7XwWgPwv1cBJQQwtIJiz7blr5ytV4VgHuZavyAaZORX8Tl+gC
	/3sNhtqT4iBdnwoT3wwE+4uoMrG83Y2MrHHVL0iG4S53QZ9OUlzkKwnitYGhK16cNjVaK8oBQYw
	sPM5HIXtdsZhTTikT6YIGLygHVIoUigtEUfNsn6eAsJ9q/FO2dYILSEvqSQQ8k7Ses4vLYoQCqN
	MJqMZH/qGGoFPPeg5xq3tXfZFbUqJpiV8FSmYiddBi6an6Cu5IVhoAoSbLbviFHsbaHav2vmMNn
	DprcwJ6qIoWYYJBb8dbIwo7Tz/zS5ns=
X-Received: by 2002:a17:907:9407:b0:c3e:f39b:2286 with SMTP id a640c23a62f3a-c59ea4ce15fmr223392866b.0.1797971205108;
        Tue, 22 Dec 2026 12:26:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a660d0asm271165966b.83.2026.12.22.12.26.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:26:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org,
	linux-hyperv@vger.kernel.org
Cc: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	bpf@vger.kernel.org,
	gargaditya@linux.microsoft.com,
	mhklinux@outlook.com,
	mikelley@microsoft.com,
	sashal@kernel.org,
	sashiko-reviews@lists.linux.dev,
	ernis@linux.microsoft.com,
	stephen@networkplumber.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 0/3] hv_netvsc: fall back to one queue when a sub channel fails to open
Date: Tue, 22 Dec 2026 21:26:41 +0100
Message-ID: <20261222202642.2284585-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219201701.1672758-1-julius@bairaktaris.de>
References: <20261219201701.1672758-1-julius@bairaktaris.de>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, 19 Dec 2026 21:16:58 +0100, Julius Bairaktaris wrote:
> Patch 3 records which sub channels opened and falls back to one queue
> otherwise. Patch 1 makes the channel count, the NAPIs added for it and
> the XDP program references held for it agree wherever the count is
> lowered, which the fallback relies on.

Please drop this series. Erni's "Hyper-V: VMBus and netvsc hot-remove
fixes" v2 changes the same functions, and it deletes the sub channel
NAPIs and falls back to one queue when no sub channel opened:
https://lore.kernel.org/all/20261222125904.95118-1-ernis@linux.microsoft.com/

The hang that is left when only some sub channels open is in my reply to
its 6/9.

Julius
