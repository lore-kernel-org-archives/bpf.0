Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672121;
	b=jxEvBvQvm4GdhhRY9FSRnYHez+h3Oe+Yy13cWDw/F+HzD2qEe4015B1KzyUiI8VTFykU
	 LAEYx+9ZsBPGMLQNItPwD1kWwgy2BBcBV0hyzPtwdPG+cunAZC8+NWv89q+roCkycfe2/
	 cP4qCJY22ZpsXjzw9EdXxNfIVSoD0sUcuoUPYoylFBmIxee0nFIf9lZFgzMZ0fgP5xDGx
	 6XQ2YgOo20FfaOUxrlz0zq6QcqcDx1VUuPbvCXy00aaZ6698/VJey56GH6MJk4KNn2ALE
	 jYLOd2UyAmWE50fuNqEHY4cPyZLKG5tPVXWVKj5KWDcAsrULY9v64WhHbOtXu4eTp2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=mClII07PExfyTjTo8sz/non2cv5mL0MBahmuvdPQm0M=;
	b=USNf1Y0fUUNE180i+nrjHAq1m1aS4c3haAqhubje+pshusd+7JMwu37JcNhgVy1ifDfd
	 HIfX2ibSoijlkb3akdDDQ8YoXIoylXuJEmcbNIFGdwkzD11XOMESye7/k9273FTBCWUrp
	 P78/v7Z2ABt9VmMXKV2yJ7xEaD75WXC7SXDwoOkDwk6rNiOY5UlVZtWLQ6NxPILaNAAMv
	 Pe3oBwYkwz/fWnsuKwki79mYytyK1XsRTzwFtXaLYKDnft99vOc1nV/Eb+aQtA5SNRc3Y
	 xn8mTQ1po1pHgehWAdkiuqyEgyPKnAC3GCpbRD+aQD/hca3upWYc47gx9p4C2Rua9Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KX0b89U+;
	arc=none smtp.remote-ip=209.85.217.45
Received: from mail-vs1-f45.google.com (mail-vs1-f45.google.com [209.85.217.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8292C606A681
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 19:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8292C606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KX0b89U+
Received: by mail-vs1-f45.google.com with SMTP id ada2fe7eead31-7db06eacdd2so565057137.2
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 11:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672120; x=1797276920; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mClII07PExfyTjTo8sz/non2cv5mL0MBahmuvdPQm0M=;
        b=KX0b89U+7xafl35g+GumVwUDYZtiN1w5RP4v7+yPiT5BfiT5YNhasEn77mgm/lTJ+o
         qVD3PsRjSoE2Bwaa9RPdxZft19MgQ2dXDbHmBYpUM5CsSVNX+bBtEHfIH22hrG1m4PhB
         Gmf2xAB66GyNGzUUpd9Ij2idiH8zOGluof8ioFfrQgGCyiRw6Et5NUHcpniibS04yprC
         SpOSndqHluRP0uNnjsN7+rg1RALAOlPDE7Ma5eIeYiOw6mNRk8yVScq5QybFzVn4NdKl
         orDtaKarSctFzGJTx2tAkAb7O8GuXJ3068FEQ4d8l45g6xZba+WOu47hRKaHpg/wDppE
         AkJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672120; x=1797276920;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mClII07PExfyTjTo8sz/non2cv5mL0MBahmuvdPQm0M=;
        b=NMpq/jR/3HW2M9zQAU17ZgAzLphKFPdBZRq2+oqs6HeeqQHj7iwwzq6YO/TVS+BSJ0
         H9A3EIBtn6esopZ3gszcHlxuIzr5rzq8Lgaz+ooaXScwN2JQst/imFZqDz569UPd2h9o
         REP/in5PPctzfiUKvGFQJUxHjAb3+FOdHFUaaXuWV+JRywdUKcsOakX61cuEckjSCzVP
         HZTMJVMBknLt4C79fY9K7FVtP7dEHrIrWAU/vbJGLDbJ5nmobDeL/czM2Gvi/+wt7IR2
         jSCHGtlXRxqb1hnlhfCoUmJ7O5tsHGqKgilCMrjALifRpevHwzQKH06xI76y43pnNmmZ
         D+0w==
X-Forwarded-Encrypted: i=1; AL+hErEJZ/ztoMDRvmFJtkWOpAx4/dAii+yV/t6NHJhKpMWwX2VClqcRDRsiaB9J8PcWOzU4V4c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHri7uRjIv0OphWFI9i0ZUMZLViul2i1p2wMascH1UW+vCFNaAt
	helpwzeTwL0v18oFgK6LuMjVYMYEcDe7lPrSw8lJ7w/fqpGd7LFOYA+psE3mDw==
X-Gm-Gg: AZFdTZcpV7qfQ+yZZVHOu8FwjZireq7d8TjIJayOlXmlfJvo699BXSiBqXKmGm9GPe3
	N72jFm9TCq6v8uyUooVhjn0PhiChk6MO/FW5l9GQxupCc0vgDLT/57a7sDpYGgeZMBcgkAZ8dqW
	+Jt5Ou7o8MXzuj5RPONKM44ZgRgzJS+uHOL7sdd+2bqoNA41U8XJPA3WwW+Q2G2AnZFcsrhHhU2
	SeWpfTg6xOYRShrXykJ7P8bosEoC5aUmXrYAgjvrUhuMIvCHl+ghwp0b5pllraPF2nyMXaEb2tS
	vIfU1ROdjRlLQf3H9uXs8enWZzpJ93K3cBIZMIQ11sD6ECoLClvWJVp8G0uLXjpMWIBaQxsV2AN
	6yGea7Qk6ABofbWhMXfbDKqi6buqaPDWyZhWSdIc9Yo26ISyTuF/wvynzqrPkv6UtIOiww/Vby1
	/q4rhwatRDzePK/4pc2fMyXqh4AgxDgGTHbbJed6zWmNdGxezduDADIArNYFWp4ff+yt4JWWbQe
	6a3cpXzYUKk79z+lajSSSH5b7VeC82m4XFeZcv3FU4x+otE9q/BRkEQ6sq2gK84563yHUd9MFLl
	c7IoSTxdoSy2WpPTk7uNa0Q4MN/q8YTNwaoY5Y2I5AY9/A+/xUFYF0lgPgARTpUlGPhHDD6tgT4
	zy4z3qeHOwNiaQ3Qnr93Zmy+xjTpSIvTzYqYH
X-Received: by 2002:a05:6102:4412:b0:7c1:5862:a97c with SMTP id ada2fe7eead31-7daec9085e0mr10179864137.37.1796672120221;
        Mon, 07 Dec 2026 11:35:20 -0800 (PST)
Received: from [127.0.0.1] (251.204.73.34.bc.googleusercontent.com. [34.73.204.251])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1038057cesm288982241.5.2026.12.07.11.35.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:35:19 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 11:35:07 -0800
Message-Id: <DNER3VMWJC47.2DQKI601HV96@gmail.com>
Cc: "Linux Kernel Mailing List" <linux-kernel@vger.kernel.org>, "Linux Next
 Mailing List" <linux-next@vger.kernel.org>, "Mark Severson"
 <gr3yf0x87@skyn3tlab.com>, "Yonghong Song" <yonghong.song@linux.dev>
Subject: Re: linux-next: manual merge of the bpf-next tree with the jc_docs
 tree
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Jonathan Corbet" <corbet@lwn.net>, "Mark Brown" <broonie@kernel.org>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "bpf" <bpf@vger.kernel.org>, "Networking"
 <netdev@vger.kernel.org>
In-Reply-To: <878q203nzl.fsf@trenco.lwn.net>
References: <awhFZdaQIUEMbV9W@sirena.org.uk> <878q203nzl.fsf@trenco.lwn.net>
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

On Mon, Dec 7, 2026 at 11:11 AM Jonathan Corbet <corbet@lwn.net> wrote:
>
> So I pondered on this for some time, trying to figure out what was going
> on here.  In the end, I reverted edb9f53371e4a, so that Linus only
> receives one opinion on what the minimum version should actually be.

1.24 is the right minimum. Thanks.
