Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172859;
	b=U2hY/aXe8mXJSaIrafCN4fSN8kSOQC44WVvbpjlcaLsHpMTQcmWgQRf3dO5w005CwmT7
	 nsXdXaOt6BJDHkRIV5WT0QoXY5BG1zXBlU6gDivzlY4YjGUTNXWrKu2klegasIHfcoXWq
	 h82QELi9q7RgZJHFD4ekk1WrazNIMrbGK23hbN3c6M1i44yilWx6zHpyP6QMOlCy6qaWp
	 pxT6Foaak992T4wFRImq2jszhjmqTn8z1lD3QPP7kBFCV/YP/2unDDSXuPWaLqgttPDr3
	 Cf02xmWTh28oms8KcuGAM9ZxzHu1ECDaVE9BnKqsx0Kw2hj6TOppSmWqBQ9EL+Ai35A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=brO+52YN2G+TcqZwg+Z4uy2zIKcH20EqDhGKhB0G828=;
	b=b2kvId7qP8GnsdLoaUkFU5pqH/bvig8pIgg1azm+2q9dM5HEDlPh0826oI49Ky9lYzXn
	 GcjkM0u25Tx2I0t3nARWWJPmalTurXgW46chzHbNH4FjcpoiJ5dugXvVh7+URGN/3ZdQZ
	 NUbEvx7aqS14E1WA/Tw3V75rm2qyMXCC8btBMKPFYvXiuypbuAY/NdaVqaFAOFYkQvpyW
	 tjFBObM4Eq64+KWjiCSQ0Px9OFWgzh+1aG8VxfZ54nJ/CZpz7m5MKHRCzfMSlK6wTzId4
	 KljrU1oojVqyKqLMaB+s3I7liuWXg6LVJRSdA16mnJNUDtvxXR6aW65PBXC6xfjiXzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D23m3T+B;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F3BC606A31A
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 00:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F3BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D23m3T+B
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f048476ab9so85933045ad.0
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 16:54:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796172859; x=1796777659; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=brO+52YN2G+TcqZwg+Z4uy2zIKcH20EqDhGKhB0G828=;
        b=D23m3T+BnpS88Ls8QN97hVka1+VtE/TmKzY03AUWHS8BtwFMazW5TXxM1LTSHXwPI+
         baYlG3OzSjpthbTs0dz7B8CFJB+QLie1le6x7x6CG5VZUDb6L+HMwHamkzeb0B73hTb2
         OJfNb0EF8C3yKZpzQ/2ZLbumzMRFnK4UAk2+bqws6PiYbm+uUTcDnGIxnGlCzNExiIsM
         bJ6aIJyNq7r9gd4zbU3rHQY3fmZso6Lr52m3/xarMzupGTJxgRoS+XOfLpLaKxc2Xw16
         9VCpjIxmDJZBmlnfAD1Il6SljEyFPl8y3CA6kjo95LZjW1YZqLQt1/SyAri2r5V2wY36
         0QOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172859; x=1796777659;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=brO+52YN2G+TcqZwg+Z4uy2zIKcH20EqDhGKhB0G828=;
        b=D6p+ua/34tM9G+7lrmduTGQdtmbOyliSRg0Py/ebn5vJAzLKgkMSnoGL7FWlkyAMYw
         PKR/540QoH9uxPlRVvCilFqWaksXj7HAaiqWPESh+MSs5V3vgHa4MAlOvVd6l2np+ZnN
         /dxKu5xoahP3hfBqajj7moUsyr+ToT5K3S/5HgFud85BnPks+GUUsZVwmCpi6Smq9HzT
         BsBiWdpMP+tepeip1L7DmK0A7pRKJg/HK8ullKjrX4cQ3a+kJfukoKCUx8/39QHnb5Vh
         PBKK3FuHobOBtM6nqNhKtaltkzkgoRAaFQ2jhswjylJuQwDwTO9FtjG1CYD3er+u2aUf
         1Lfg==
X-Forwarded-Encrypted: i=1; AL+hErFxaWrrwsIKcx+scB9SoUm4OAYSxCwZlTPdUcBtfuRiAVgdCY4eQzsd384FSr3Gv0gh0bQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mSQmzJ5Kt7Vhzfb5MbtxLd2en6/x39er93X8+P9XI/FXMFX9Z
	GrJvN7VmgGNM93T3WvvwtkisT5srsEnj39BZp9VovCyN01T2mc6C+s7/
X-Gm-Gg: AZFdTZetp0mMyh/m9lT+jnvF1uNK8HAhps+ZwDzYCGRirOwuPSe51vK0570RPDwjQcK
	npePWf+142KMgv+RZrhNCXe/cqzvmAkfmkZonKRNsuq0vE2nw3+ubTaoFZIFb5Pmw+7S2YIK23H
	TI/SauDl8cMO3mbEv2dJ07wK/86eXQYa1K37MgPLq3yrwDN5ByKJsuC65CZDRBaZOYYneEhcDzO
	sy4+RtApad/JXPQc8Sqrw5/yHIKacbAC9phjsUyfH5/rqjET8uzd6KrjMKopxb48GIYPkqgvscM
	GEYej5bWfHG9A7IHqGlzCDQg19QG+nkDaSnQ46mKLhKny7AkWni3Al4AEXcJWra3vvTmRfbAoO9
	+nY8ejbT5/GqTnOXa8956cNItMCtNZf2lpJFahBWQXH2wHRqe5JIZIvRscHrBnRs1Az7ZplwQce
	GUoaNNbBKBwziOhUe9mu1w4yoJFhqBfcL09KhtJZrcMnZDyNC0W972QcbZvLbeE6zuPxr4G9ANc
	1N6NbEacRH9BgIRfQt9RkmDmVT6ljiDZT4qSJhwSHg7Hz8D0uSQaSs6MUczdk723hSUhzjTo0Db
	M79NKvBtgns1ZvyprdkivNhubANwJVO8gUbOOcoQgMW9icMiwb8d9HcOBPjoX9S7+qQEjO0+ADh
	/8o+cTY8kKtdbcvK8R11oLxxUcejUgRmlZA==
X-Received: by 2002:a17:902:c408:b0:2f0:4df4:8985 with SMTP id d9443c01a7336-2f04df48cadmr387735845ad.42.1796172858444;
        Tue, 01 Dec 2026 16:54:18 -0800 (PST)
Received: from localhost ([153.61.198.242])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1542d2db2sm33966585ad.36.2026.12.01.16.54.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 16:54:18 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 00:54:17 +0000
Message-Id: <DN9U4ZGYM9RU.1E1JG2E31R76O@gmail.com>
Cc: <linux-kernel@vger.kernel.org>, "Andrii Nakryiko" <andrii@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "John Fastabend" <john.fastabend@gmail.com>, <bpf@vger.kernel.org>
Subject: Re: [PATCH] bpf: ringbuf: add wakeup coalescing
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
In-Reply-To: <20261201192254-mutt-send-email-mst@kernel.org>
References: <5663e1035f52f0b358710721c1c77e5c73552a2e.1796135892.git.mst@redhat.com> <DN9T701R1EG3.2P5CO3XIJLEQ5@gmail.com> <20261201192254-mutt-send-email-mst@kernel.org>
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

On Tue, Dec 01, 2026 at 04:29 PM Michael S. Tsirkin <mst@redhat.com> wrote:
>> Sounds like your tracing tool is simply inefficient.
>
> Oh yes. Yet I don't have control over it.

Then pls report it to the people who do. It's two lines in their prog.
The kernel shouldn't work around an inefficient tool.

>>   avail = bpf_ringbuf_query(&rb, BPF_RB_AVAIL_DATA);
>>   bpf_ringbuf_submit(rec, avail >= wakeup_data_size ?
>>                           BPF_RB_FORCE_WAKEUP : BPF_RB_NO_WAKEUP);
>
>
> This assumes that every bpf program is tuned for every hardware box it
> runs on. It's not gonnu happen.

The sysctl assumes the same. Its default is 1, which is what we have today.
Somebody has to find that 8 for every box and every workload.
Then that one number applies to every ringbuf on the box.

