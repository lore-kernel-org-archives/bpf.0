Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796488486;
	b=jBWN+4zmlNbQVjO7uuzuXE95NrDK6Ek+k9l+FVHujy9dzDV7fQDpvdP/NLKwvL5jwNQq
	 cogCilrxAty/TDx9ZL/NVb1aqpc7YP61Z8lhQdKbqS8j6+y4wI/aFYnBwLvIsh0Dr9Bk9
	 oCI8t1VidfrPwI9V+z3qbBqI+XmEb2FfiRSYdXqQ3ykw3+4vSWnE819VEuiCK+WKBWypi
	 txCH4X6akRDi9NE3s/y+z97pDYYTuLumSSoElnleIuKIGAf7TC9cvRgvaVjsvWF9LzrST
	 SNhB6Uj0V9rnjWfLMJxe0+3/vNclB0hEzlccpck4vNwUjLksOJZaYj5R1GZens9bLdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796488486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=iKlBCON4jmFqvM89MEvMm9h4KMhDNlGyzhPYTRCjm8A=;
	b=J1Z+0ZAcU7gDBkKY8tpof6/fe/AkUF4BJEO4h4bhTnCv1YtWMOs7YSZgsVlCkfANFDh/
	 U45mzidcRjIFr2SH5/NLyOpsFXb9HgPmCv9aZQLMZ3bk1CRZKPhlrgSxE3kcS72phsKqU
	 Ea7WzFOmPXYmQX43BmxYLsUn81UHNCRn3+EE3fPwbeZZ9k0XuipVsCpCy1NOFVvv7psg8
	 g2ojhlzpxgMCNNwTR8ituoZa8gQ+ZFYl9v8DAhUIR5Z6drd9FjEns3P1n5DIY4KRRM8eh
	 BmfdfUGgyzWtja4/FMpPC1e48iEjAQWPwdlwN/AGgo9ppjeTjWDQZZlGZ0LA28zio5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kGGEFS0l;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4874C606A31F
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 16:34:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4874C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kGGEFS0l
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f07a960666so19358055ad.1
        for <bpf@vger.kernel.org>; Sat, 05 Dec 2026 08:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796488486; x=1797093286; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iKlBCON4jmFqvM89MEvMm9h4KMhDNlGyzhPYTRCjm8A=;
        b=kGGEFS0lSNyf+reBBSs5c6c7mRzXHeLgtwapn5eSGqCKPhAf0dGAU2fdcnmaZaZa1P
         ZUb2rebOT4chqwC+HnQ8UOp/jIgg4WoXZzp6k3cE6vxxg1sC+LD2C8qSxpF3ww19wfSK
         1y9J3l2VVKoe09EWJiNnQZogFkWHKlu3Nz/YVk4LOcNDCOWuUsabBaFhuoRzK4Q2O4PE
         pXS/xhyCVdg5WaL8DqL5raMIcsiUs1nKZktSDdLuo3UwOjYcXxD09N7M6qonCyO/Wa0Q
         ee/wqKD8FPef7zhl+KoV5D+6HRZaQNIna/IIlRY4j9/zycdQGGc902OBzfCA+Mo7TbVY
         B7gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796488486; x=1797093286;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iKlBCON4jmFqvM89MEvMm9h4KMhDNlGyzhPYTRCjm8A=;
        b=krDXn9uuNqlfv78gnbYOGkIOefGVOdOlwUYIzdtscMUpBufR0GRd8rFumuNxeGBAru
         6dLqtTzYVT394NySo533qSUnbgtJ6U5gq/Wjoh15mkozg59EVFY6TrtLWvTyIWiTq7qo
         f/PVIlbepBX9q+WxC+xFqWmZ142/1PnD6mXkOZBGr2K92/gT10u8cwNCiXXza7zIJ31h
         nQTJsynxfybE7kVCDevm66b9c+vY5SP4TE1Q8TPKFrX15nQl6XtMC1ohmJDnODjOl7od
         SADtY/A2HuL/Inq3viUaxEn7/5xs0UNK0uj0SfF1FBjDOGJt3yq3usMBqOr9rMZXW4N8
         4+PQ==
X-Gm-Message-State: AB4q+uEye/t3CbvWTvI6TOy98CbxBGWT98F2A9bPjB1XlgG5hLEa/iNF
	3mP/VFkAZOkRqcccsIlALSZG2lHcHm/0urlcPI//jMdVy4VUUJUEzOKT
X-Gm-Gg: AZFdTZdBlgsWeN6OiUc3WEFEoNy6RkaR1PCdy5HPF4CPtt32iuWNCnYk5VTRn53Px0f
	FnxpUHSZsEarQcmRQc3JSXu4NgoAcZu0MvLDdjWg3YQ0CFJpQagUqIOreQyN7D9xCvmSI4bVYxX
	9dqhJlOOxIEBeMOKX9J0s9gzAK5INRKbJfC6CeoeQQ5X+s3tR5Y9nSuA5l3zh9LPmH7VSF/pIZt
	Dxbljc8QlUOmv+0AuN6urDMsj1eST6DWuVZBnyhuC0gjFkRIPcWT6eK02JdZzNut4Oh+MSN1BC1
	AH4NcEJtMyOrv3/hy/6ft/MRCiIH0g+g+psppTxNbEfbyuegO/VHq6pwG8S4hSg45hqgXIyWF9y
	7TemLOAJTF82EcvmIXcmLBjY6m+hIRStCUzrPVhY1p5Cxf0A6a3NWkA1jPdlmUl2EVDyvvjaorL
	mjlpOranPpEbprhsNVCjo5fbgoqapu2Yp7c4j1HYDpYfuTh49ypdLkYp+0bcDJudSxxyGRGFT3H
	gOBcKeXCEe3+enMyuIN1RmQlpXfQQWTZCA36aVTdb5XSlGR9AZMeNXnNrKVw3WUne6aDMWP0uO8
	Ukp1k0HscG5xgwZ4KaWWYa+9jaT8WElllPnHK3Pb8qm0/h70WZFAJLcK9HZEg0X/swkCIs8UfHq
	0XM0QHzp2h5tzXWowsUindwy4RcuqWYS9xDc/5qOLqObRLD46yO6RuMDniw==
X-Received: by 2002:a17:90b:3d88:b0:3ab:c80:9370 with SMTP id 98e67ed59e1d1-3b5e0653325mr4371608a91.20.1796488485600;
        Sat, 05 Dec 2026 08:34:45 -0800 (PST)
Received: from localhost ([153.61.198.247])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm14691935a91.5.2026.12.05.08.34.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 08:34:45 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 16:34:44 +0000
Message-Id: <DNCY0OKQZ0ZC.1KDUESVZLO2VK@gmail.com>
Cc: <bpf@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v2] lib/buildid: Avoid wraparound when aligning
 ELF note sizes
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Thorsten Blum" <blum@kernel.org>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Song Liu" <song@kernel.org>, "Jiri Olsa"
 <jolsa@kernel.org>, "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>,
 "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Emil Tsalapatis" <emil@etsalapatis.com>
In-Reply-To: <20261205131119.105160-2-blum@kernel.org>
References: <20261205131119.105160-2-blum@kernel.org>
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

On Sat, Dec 05, 2026 at 05:11 AM Thorsten Blum <blum@kernel.org> wrote:
> For u32 note sizes, ALIGN() wraps the values 0xfffffffd through
> 0xffffffff to 0 before check_add_overflow() runs. Parsing can then
> continue as if the affected size were 0.
>
> Use u64 for name_sz and desc_sz to avoid alignment wraparound, allowing
> check_add_overflow() to reject these malformed notes early.

The code is the same as in v1. Only the log changed.
The reason for rejection is the same as before: nothing is broken.
It doesn't harden anything either. The owner of the file writes 0
instead of 0xffffffff and gets the same walk. Size 0 is valid.
I don't think we need this patch.

pw-bot: cr
