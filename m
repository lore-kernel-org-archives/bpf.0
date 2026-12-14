Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290304;
	b=iHb0WnK2yHZOv8mDhBAmVbyN43y9OsJO7ff131nrq08VSVfXVQxSE+61/wq6pMFUmTR2
	 NabwnzXjIZHS34E2+cGhj9zXpDVJH/BJO+EKpfBOOVp3l0k0/GGPwpqhHIDmrfYGpw5GS
	 c+lySUVOSh+tM3HhrLwLa6IiMv8C+OhTdvHDT/jgwl9EILB7fFWwGAJZBojDPwFjSp/f2
	 kZVjkITYQllqWuu1gLUfs4o3gdRtsXJRboim1E3JtFej9jrkJ0n4VZMU4Uwxrp4OjUQa2
	 66vPZWqPcCtVJJ6T+jmvr9YFAA2UlZbJrlZGmEHMfb6OKZga8yyVnII94MEZjn0kyWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VeNvDbgSBL0b7ZCYPz0wlZiJwpJocdZ5ioEBhCBoax0=;
	b=CwlKweOyb/HoQXLhYRzOehTDbzU1mc3zjRswAXtg+jE3DZDuuqn8bR9QAbEyTbBE2wF4
	 VxEY2AqYTjFfYAn1QFHSe/v7LYikGooiAbrWtFvMXHMDh0dFx+ALl09tZaU1GfGd6khsi
	 cie4roQ8FpRAGVbuBwhZncLSmIXuTJfHOTMQyo8e0FofLvTspW5w38nMEGi9swyE9nzyB
	 4nuOMEl4MYIpd/52cRPWo3jUrKI1lgRID9QeTMXOFBv+RPlxOs+kSyVllYInNhd/ZxgpV
	 nLA/UrBI7c3213KJET/IYGkDGZ/HPQDpb4C9sNmvoncJPcr5Zhdc9B3y92420YfPgNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDhsx3mB;
	arc=none smtp.remote-ip=209.85.222.51
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8853F606A31D
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 23:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8853F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDhsx3mB
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-9a13fe9a76bso6629241.1
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 15:18:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797290303; x=1797895103; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VeNvDbgSBL0b7ZCYPz0wlZiJwpJocdZ5ioEBhCBoax0=;
        b=YDhsx3mBeDOQDJ/AX7XEgkKoFMj8uHHoIrUExl5bJr7y+ZmRF3elPR3MBW9W31DCFz
         viahad4tXY0rpaaFVzXHsi+ymedmw1P5IHMo0THLZE/tjW5N8x20Xk5HaMjNh+kcT8tg
         3dhbtAuRA2Gu75YKhk6XaQbmv1Fmd4ft9yeSSe35zH1osWSpQxiZ4kWIrXiSASKqac2Z
         Da5551613BnTeFUPjI+QeQ3ajPfa1zHYjMi03tm6af99lqoQH6TXcM7pTJyfPkHNqUx1
         25i8SP7h9ScNkSTSbTctJEG68hn/RgcTlek7jnWvz8wud4zMQoaDS1xnvh/xq5sg6cGV
         t/Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797290303; x=1797895103;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VeNvDbgSBL0b7ZCYPz0wlZiJwpJocdZ5ioEBhCBoax0=;
        b=ZE760NnqcmQAYf+kGpO4wMrYylTLSUVZ0Oi1wicJuVrs0hPwr16gez0ok5u+g7h8R/
         kYsg8W6lwNykIxUOzUoK47Q4v0oTdUj6qq4izcxbhYz8QWcK4pYOp/fo3NXqIFOOkGao
         42id6Xy16a/d1e9ruJoF6913cpvaraXHCDNXwIr0tZXz8F3bw76FPHXcuIBJca3irGJZ
         u5lJ0R6x007Epq4uAbkJc6ARARp7GUFS9jPKP51vksFhQZiW31MUX9SGGWGRWtob3ioV
         05d65tQgN3sZ/q6EeyRcCmpQzNnIm8dKki2RWdrJHrkw5pJ7uHBGHiQdpZtLLJqiCj2z
         PxJA==
X-Gm-Message-State: AB4q+uEfgtyk3uP9BUhqUqNya6bQ1QsjMK2yEL1vZUeKkZK6uzdj00YL
	j5WYumX5qWhKbEhkGZYZYrYYBdtDEQlxZtajmIKH1hRIalq3hxJFLXNX
X-Gm-Gg: AZFdTZcoe/rxdQDMLeP3O9w29tDnQKnTxgF92cW3byBCsE9BTkZ/xd2jruNti5HVwCX
	HS+ALBdZuP7SWopEZTDO/1oabx3vJzWnwO1QCBO/cj4BhJt2UPveOUMR3vRxhdCmbAgL0BaRfiB
	LJ5R6922c/l3HRYJiLxQ4jFFUV5iS8tF1iTDSIdSGvUPYDxP2TkkAxikMgcExj9TrNY47fJHqHP
	2FwcyHKpOc41rafhq+mcRfiuwtVXM5DtzWhpBe6N6bEu5Mb7cc51RS8y8F3ZCFxeHo6mbv9e6Jv
	YFq/zUFGfKMCdoGoC/6NztUsq3IDdWC/HaA4U6T9wXuh39/b+dqdpP/uKQrzN3jyDFgP295l8C8
	DlcHFCA7EEdr9Jdt79KZ9/RY2sPEBNS3F/IIxdpqn+yOtpVFxAaWmsEJY2f0ieT+UAUkT4MljMG
	jh60B6AeoNHmoR2e3iEX0c8sJKC+/fezy8GnI3kpVm0Xiqk8Zvu37Nw5etSkpRQJKokYyl+utQz
	I0qhnuY/gS+OsZM7MM5SQuxDaEcPntMU24KBawzyz7lMrW3Yg06wHWUVRQwZkNlMG0QvOwXalFQ
	64h5TS2P3d3Q+EXUXxyMW2gpIHV/IcQBrFmve6Bnu8wrtGRjk2Gy+6qyO+JrBIojkv7LPZQHNON
	cJaomnRp8SAiQZZ7zSDjUwmYldFLiyH9Kjg==
X-Received: by 2002:a05:6102:6c4:b0:7db:2005:4c24 with SMTP id ada2fe7eead31-7dbbf37475cmr82305137.34.1797290303306;
        Mon, 14 Dec 2026 15:18:23 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc0399fbcsm42276137.0.2026.12.14.15.18.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:18:22 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 15:18:12 -0800
Message-Id: <DNKU8HUU8AXZ.U51BC3X2VE50@gmail.com>
To: "Anton Protopopov" <a.s.protopopov@gmail.com>
Cc: <bpf@vger.kernel.org>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <eddyz87@gmail.com>, <memxor@gmail.com>
Subject: Re: [PATCH bpf-next 00/22] resolve_btfids: Untag fmod_ret targets
 that are unsafe to skip
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <CAGn_itzTvreTdMNN1fXjy_ZjJTMoWhuoBcnJgxzD0aHs2MNhvw@mail.gmail.com>
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com> <CAGn_itzTvreTdMNN1fXjy_ZjJTMoWhuoBcnJgxzD0aHs2MNhvw@mail.gmail.com>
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

On Mon, Dec 14, 2026 at 02:50 PM Anton Protopopov <a.s.protopopov@gmail.com> wrote:
> > Tested on x86-64 with GCC and clang. arm64 was built but not booted.
>
> Tested this patchset on arm. The number of hooks also drops by aruond 20%.

Thanks for testing.
