Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414819;
	b=FFEeFMTvld8yrbYdrZFUtS+I9M0KzgRzGFDNdt+wtIyo0UzoIX04zdqwNBSnZOXpJm9k
	 8U4P+ehTujccr3LovhkahKqArbfG5Lvz1mfpTR5MU1spU0Dy7nPdzBg1IPaOzBPU8VuNu
	 RFNNrs9oUxmJRnqxrDrlB+6by9dpeUydr1sWlXfYU6DOjDyrYTToaJIZUgNavPA4PrNah
	 X1YD2HN6e/niMH1oV6w1OH+DjnbqYwKvVnmVcTq7PfjMdqTAcy8X7F7o/5wJkKBfWeK6P
	 AwgRZKijjomOUL4rv0b3Ap5Pum2XrgCBPkSJkR6vEtkkGp3A9VBQP9WQYdA/B8q/6dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=6AGQA/CxCGZjMlXZ4eVmewK9NTJuHsMr3F2MyCWcJ8Y=;
	b=NJYk9SoEYoVaHiAPnwDOHpwGmmPw3Axw853M6zxf5E+//eMpP7dViop2Uhjy0iPCgOEq
	 CaJTBzVUNcmv7w05dfrAJGXr0aqg5EnKgOztXjyxnZYrtj0CTqWg6kF62eFkRCsvAJCLM
	 VOvWzkU21OPNzgNc/h1WvlkZ9DEVgV0Z+4zPR4cIuxrEJ0G1ctsmf1RJYeXn9quZ3+k9M
	 sKhWhhpnVPncZ9LxaGTzcxMK8Pkl7gISetos9OO4NCcAtK9dI+qljWdRVbwVrAcqorZ9w
	 ifz3fi9r1M7K6Svkuz/zkFMgOjZ0tYOCs7/3SehMk2saJukR4jgnM2lJLkBmjOYMbJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ioD5H/jf";
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B191606A32C
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 20:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B191606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ioD5H/jf
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f037bc348dso9716565ad.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 12:06:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796414818; x=1797019618; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6AGQA/CxCGZjMlXZ4eVmewK9NTJuHsMr3F2MyCWcJ8Y=;
        b=ioD5H/jfLkVD3nGeuuGIO8MqwQp4UU3LBEEsJERVBsMZWCNXEiCBj/cSe2VZANiWRu
         yXS3SxU/5N2nmOG1ka1i2hCFht0eW2DxysGT3XEC7ECZ1uZVz7a9jaNmoEFGSn2E8h5W
         nLIK/PPMvD/7br/qv1peq/uE0XlyotcSv7Slof417AgFNGCALVQMl4lVDK8NUU6LIe3B
         Nl8fXyeLVRlGTnjT3k0yL9/Ym8zxBBpJKI2CRvSAEYYQAnBjqwY+fvPpFNFKE1hgHoJQ
         +D23Oblw9Lfs8Wu1kCg6YJuyYVAIdywOoZViUyLBBYS0Dx8RUJwxWKkOMNDrXBUZEHC7
         qD4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414818; x=1797019618;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6AGQA/CxCGZjMlXZ4eVmewK9NTJuHsMr3F2MyCWcJ8Y=;
        b=yWaTTyRHNAoqtsaYUV23QMGXo9MBv9wtFvuKYI4C9LEl1pPxUXDGTJZEBc5bnZTOds
         VFyt8D5PvBx15arAK6tcAyWSnI/AYV/rpsNilkupXlTb8x5JX8MgaUpn+pZHfgBqnKHU
         ZbrtTJt9vT822a4caJpHJMkS3OMBqsQQExi96oisg5TTp2D/8tGqIlWvNqS2wFweXyg2
         HBWs7p/YJHIs10LWT8AC0kRF3XeCBXw0wIUjfTTVQWCh2uAbK86+81UvtiJX44VC5uSr
         kBk1NM2MBkDJAaiHAQ0IQO6LqG2DLN3Mj37M5Fe7ZEW8fbIxCTVyjB6vfSTtxOobuUWC
         z0uQ==
X-Forwarded-Encrypted: i=1; AL+hErGF0nT4mvZtl8hKdeXA5dFwqnEZ6QDDRcXkU11SxV6YBa+5/3jKPosUfjwsVkiBc2ljyPg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBWK+0KqAn1nvko5uiCNn8arN/XOlEPUO1vXebXb/T2EYaNHuh
	gDhdWUe36PQTauNds+7GBcOJjzxjltCGACA03xCEJCjw4tPpSKizzdMO
X-Gm-Gg: AZFdTZfPJ/NuRq1cTCilISAyBXtut1oRB2LjVUkgq6J/41HMXeMChuSJ1n3Yhnt6h95
	E5ScK2jOrRpiuWKyQDXVzPwOuOhhhDgzbU21kIdfpGEBUQzvZrluWRKgFUWka21P3s9GBfIowh1
	rSVgK/MYzRzr9nWbIqECBP+Q0U6rxXrtIms5tNPyfRMr93MrREeOV4EXzsaPUnMaFpoQdsNyWjD
	/z55nA0p9qAMBzxM+bSdQr+8sXFI3LFc3WpWIrPjoRz9WWruJmDHpYz5hcy8N6gUnhPpacdPnzp
	g6+U5oIJiqu6RYzE60T2RywJX8Rg4LB64y8LuSm8sVkVVoCXy7LeO6q0AuBSYgXIFAf1IQaQ/d+
	NJGTKhviHK2MPY/l76XoZ+Y4drVMQrYM9XgNpNuDO6D4v4NlqL0i1dz5C/5MpAlmaDXK7rndxbd
	ng8rDu8XMbsQo1G5Ne9WH3OKeB2URjUMgT/wKQNd0Rv45lPatdDZG3g15duaR8b64BKQ9B2q0eD
	bHKmFUn9ST9g+9pKjOE6G6VOzHoGbvNkitXr4vNi5kfKh6gHKrVD97OVV5iAeCA/2iOZV7MWxqj
	2lqpH4DUb6uWVKGTCeCEEPzzNdS4XOaTj8QJiG5YHT7IzgN3ohfRtnz3GbHA9LBTtuWexiiA/z6
	6kD2HTSjHG/gJtWGOwzSNCNwsxJRNdunnQA==
X-Received: by 2002:a17:903:b0d:b0:2ef:e9df:2422 with SMTP id d9443c01a7336-2f1ba135b13mr26171215ad.16.1796414818324;
        Fri, 04 Dec 2026 12:06:58 -0800 (PST)
Received: from localhost ([153.61.198.249])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7961d31sm17479315ad.59.2026.12.04.12.06.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 12:06:57 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 20:06:57 +0000
Message-Id: <DNC7WM60THPM.17F6U8MGWR3V0@gmail.com>
Cc: <linux-kernel@vger.kernel.org>, "Andrii Nakryiko" <andrii@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "John Fastabend" <john.fastabend@gmail.com>, <bpf@vger.kernel.org>
Subject: Re: [PATCH] bpf: ringbuf: add wakeup coalescing
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
In-Reply-To: <20261204042919-mutt-send-email-mst@kernel.org>
References: <DN9T701R1EG3.2P5CO3XIJLEQ5@gmail.com> <20261201192254-mutt-send-email-mst@kernel.org> <DN9U4ZGYM9RU.1E1JG2E31R76O@gmail.com> <20261201195613-mutt-send-email-mst@kernel.org> <DN9UONU9XA39.1482A0DDDYWDR@gmail.com> <20261202020853-mutt-send-email-mst@kernel.org> <DNASS50ALPB1.1MW0MMZFIKO4L@gmail.com> <20261203014921-mutt-send-email-mst@kernel.org> <DNBN9K27PMWZ.9QKBB7PQ9HXY@gmail.com> <20261204024719-mutt-send-email-mst@kernel.org> <20261204042919-mutt-send-email-mst@kernel.org>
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

On Fri, Dec 04, 2026 at 01:30 AM Michael S. Tsirkin <mst@redhat.com> wrote:
>> Apologies if I caused offence, and thank you for the suggestions
>> at optimizing the monitoring program. I intend to forward them
>> to the vendor.

Is it falcon? Known issue. Get rid of it.
It can consume half of the cpus just doing few parallel linux builds.

> And needless to say, should you have other suggestions, I'm all ears.

Did you try cpu.max? With systemd:

  systemctl set-property --runtime tool.service \
          CPUQuota=0.5% CPUQuotaPeriodSec=200ms

or by hand, "$MAX $PERIOD" in usec:

  echo "1000 200000" > /sys/fs/cgroup/<cgroup of the tool>/cpu.max

