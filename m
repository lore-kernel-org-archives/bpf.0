Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934741;
	b=BdCw74RzHKzT/0Pq08QUlHpdjT/krpXAcCEbQG2lxhOIYxtsUc0kXHx0xH75QfRzCwjY
	 oCZaLOQ+pKFRttsHVA5ONEGPg0ywk40KHQ+ZH5BTvMzQ4lqnZZZtmL5p0TdMkTw7Dhpur
	 qJyQ9Qu/w4K7GQAK/ancdTROZHJsiwRZnQUXVfImfCcBDlOUBtrCHRvl/UGVpKoe+GL1b
	 E3dwIOPrVqX+K78yIi/Qh6Cki/FfLDShnQNUaNzrXz29e+JEy3n7mgLqjb5XB4mMhdrbF
	 25AfxxZ+bfwc7DoqKDMGvxb+JlcnkSXvjvDeooQj3ypTYyLp3Q85KnlSaXpv7VAKzhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=IzVtVJytDrRIYygU40sD5DKYPfXuu76qPMdeLX4lDwQ=;
	b=feiYqUzG0SpvucHpYvUjMlVqbVjc0jUHm0UkjfGWmH0rrIKlfVCjxaPWH1/Zd6+UMPdd
	 jQFD/o46aboGvMfmFZKqrtjfSyXCGStbFt9+7jHFWua69uDsZ6499/MAOAny5KIbA5kka
	 IvAeEVM9YTbEVJtjAPk6Ah2exTCinFuhHZcNZzu8U09ccxjxTmPtVKEnQvPg6VCGjmHS9
	 P9afqBKH0Gtc0advALnYvVJ0IZawT7O1K9NNOmJFF7JFEEk0IHp8wlybZjrkF3baKA2c4
	 5iKUolYp3RZI2/QZqViMgFh6HeWb1WqnjeC+Ox9arCjoEgx01Hi0oiLrbFXpUkIytTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0bAMd2TI;
	arc=none smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD55606A31D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 20:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACD55606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0bAMd2TI
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5c9e7731b34so123003e0c.2
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 12:32:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796934740; x=1797539540; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IzVtVJytDrRIYygU40sD5DKYPfXuu76qPMdeLX4lDwQ=;
        b=0bAMd2TINoDMqvkI1otIZtb635DGGM4CeaROQh8OSZy/kt+pDH2ugBabw+drzFyuDm
         cfc4eauUqJSw9iFL9rjeZ8LkkEqDzGryGck4765lSg10Tzo4QWPQXCthZYyxagW6iXuG
         koJscNPAigGL20ZS8rKwbXv5YKnLQ9WdlrOVdoP38qOJUEBdYdCWXi+zz+osMDj5LtER
         5pgGHba8IjzOQ5eyAnMPnb/FsypOtc9eVrkoUUNgegtYUuaQQ8BAUj8IkfUSb21QT8ri
         iTsb7NY3K/zeuFTflcNDdZU+O9BXpOd8x5Czmh/A4ZKs7D2GS87iRx+WiJkbqhEzmWxX
         B2Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934740; x=1797539540;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IzVtVJytDrRIYygU40sD5DKYPfXuu76qPMdeLX4lDwQ=;
        b=xINk3wUdrg1zLtMIoobhW+2keX2lobBmQadXpep/5HQIqMWRiF/n5lq3TAfl9g25ji
         Tb70V0gvGk/l8CD97hqgPAsh39xv3t8RtG9hwLJDzOKv1sUYHHN4MiVB01cMMj0llyH1
         leWG3pAGlEi+ZdkLSvCVvAl46ywgjssmthUAM7JGk+O2bjev73vPXoCmd5sDApP9WbxL
         HulltbccmBmgdVzrD/xGb5h6cGcJVkrSwIboOXMzVmdgz21oL9g2zcZpJlnx5o2HmHuV
         nkT47gLWu037vG8HSTWGOa+bz49dsWgjQ5nHS3+SwRAbkWlXxSteA8/OkQUTSBwHFXGg
         AS/A==
X-Gm-Message-State: AB4q+uEHIenkTeyewe0PraeW8Yqg8NmBnyfUhEshweBfAEDgnyjafd9+
	faT4OO7OZyGKsa/YMMymK1T6hB3H1N6pcB1hdtgbkLYQ64BJ6RAIl/+ZMsv4Dw==
X-Gm-Gg: AZFdTZdSqM4u/vIP5q3IiDrX5cwJpNcRDZnz86nyn9goNuCt1TTj0/lckH042ct5D+z
	GsOmUqW3zzVHmLMrcUdgsZs6wW98DD3tBOpjy11np/UPoQtcN+aB32VcWO9tO09GiMrLMhsnKoP
	7hYQBA2bMiGlwS2q+09eWIIoCPV6jBABlpi2VvSCXh4qQq8n+oV+RQVzjJ9ddTR9soBQ+EJyI3+
	Kb9PfWwI9viDVeqexa0qsmpwfwHMk54L/ndAfBFAhKKoT2qNQQ/pmDt4WBEqqXhC0e1sANjI635
	fUYCgXSqxUNvtj4bn3niHjg5s1TX40fl2ttU1bJCUYCPLs5Y134jaZE6M6mXkPbYzxGPSVFUh1C
	u9icKmCUQiikdSoWmECW9Vm9wkcZYYWPSaRhVa8LiPa2Ek6EeYgOainZHDbCg/Ob1P2MwXJQO8a
	4cDPosSZXMCtVa2BaDGqH2/m3SpbzWqA+2Km4wvgFOVTNyq2WN6Mglk4kJvmZmQahTr5GwQwh0H
	wUterxvOKLoHvzwXsxsIAdF4U9RvCwvea5Ar5dYf4Lig4mqywktuisMhjbm0Noqr2A2S+n6kNV8
	uDR1Erhd2oCB+T/1GYOXBkInojSZwVIpo28WQspeFF2K8OWKQ8BfBuM99zRI15Y+XKxhKlXG6ez
	u2X1aOWEmmqoLSJcWWLxI7JNl7nL3vmrWAClD8WeUT60Ihls9n1sDmqM=
X-Received: by 2002:a05:6122:4faa:b0:5ee:70e1:55c6 with SMTP id 71dfb90a1353d-5f06747c13fmr648087e0c.3.1796934739402;
        Thu, 10 Dec 2026 12:32:19 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f067aca1bdsm160377e0c.17.2026.12.10.12.32.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:32:18 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 12:32:17 -0800
Message-Id: <DNHC7ADPQMD1.34XKV2842IJ59@gmail.com>
Cc: <bpf@vger.kernel.org>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <ihor.solodrai@linux.dev>, <daniel@iogearbox.net>, <memxor@gmail.com>,
 <martin.lau@linux.dev>, <song@kernel.org>, <yonghong.song@linux.dev>,
 <jolsa@kernel.org>, <emil@etsalapatis.com>, <shuah@kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf-next 0/4] libbpf: Harden BTF parsing and btf_dump
 against invalid BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: =?utf-8?q?Mehmet_R=C4=B1fat_=C3=96zkal?= <mehmetozkal12@gmail.com>
X-Mailer: aerc 0.22.0
References: <DNGTB41UAI8Z.2YDS0R2CQAY3J@gmail.com>
 <CAME-iFLKW9L9AJ_R-QkC51wBzC7Ak9XYcpnAFH4VAcadHMNsdA@mail.gmail.com>
In-Reply-To: <CAME-iFLKW9L9AJ_R-QkC51wBzC7Ak9XYcpnAFH4VAcadHMNsdA@mail.gmail.com>

On Thu Dec 10, 2026 at 11:51 AM PST, Mehmet R=C4=B1fat =C3=96zkal wrote:
> Understood, I'll drop the series.
>
> Andrii, one question before I let it go: btf_validate_type() already chec=
ks
> the type ID of FUNC and of every FUNC_PROTO parameter, but not the
> FUNC_PROTO return type. Patch 1 only closes that gap in the check added b=
y
> 3903802bb99a ("libbpf: Add basic BTF sanity validation"). If you would ta=
ke
> those 3 lines on their own, I'll resend just that patch; if not, no probl=
em.

No. You'll get banned very soon if you don't stop this spam.
