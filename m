Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287228;
	b=gGnfOsjtd+mOWab7MF02WUboAkexzakCXKqwsNRC98rCpk3TqzCld+njLuRsRg2RSCXv
	 l7lkp8NPFZygnopfwTQaD+PkOgE4/BfSnlfaCJgTNacSVg4Qo4I8dzJUrz67dYhTeQu8f
	 Y5UCquL7/uP/C6zQxfcQbXzNa7/3b2YkpWv+0JRvErz1Be/Q2TwXW6P+RVFf16qZJuT+a
	 gUp4F4z02Hv1t8CseaAMvmynSGMoRpZn99Xw2BkvdmAKka741cLiDDOFDxgUwVFDE9yTv
	 HiItQLXTLhyOymmAN2R8Z6d2sYOXG1Ye6Rr/B6xtKWr3SIBBbd4IeLzVeLbWAvHQtRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yBKZAptKUODIjJYOvXC6O5xqVwdK6ebWvCsU2khR/U4=;
	b=ASOWgydl1wcj3h9fPLA1O1wEzz6GbNLW7IaQ3KtRgbfm1cy2pKwbBpoDcdC93h1LGe+0
	 vcppM4y92IRvd7kuP1Mad3uTBw60HzBYrEnASqAxcNG6IWDd451yT7JCTZmvAGnyfC7Xe
	 FMxg+FNXyB+Ouc+7vyqYK4SJHsD0Gjg9WALU34AKOkFD9gmBGpnDkQ3SW4oxCOzOMrH8S
	 Sr6m18lRgRreioci0dpynDEYxTHJY20ggFDiVagrztKzaP1cqHrxi3gEDw/aYVLb5h5Kv
	 fPA6oSQLR7HPO4ACQSMYA48n6n5UeElR+28W56GrAEo7aNrCr+47fTpB4ietOFFlGWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=I9GqfXR9;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A41606A321
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 22:27:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82A41606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=I9GqfXR9
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55d67e5a29so23310066b.3
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 14:27:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797287221; x=1797892021; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yBKZAptKUODIjJYOvXC6O5xqVwdK6ebWvCsU2khR/U4=;
        b=I9GqfXR93rpWvyGJ6VCaK6a9hvozebLOciYY/ahHkv5mTSzEUeuBijrTvSjVbeiISP
         ua85CGwdDJFzALBBOz59LUzCXWl2ptR7gspYMgAmZjC9zFU8LtFW5dx6+4tJN5vgQueQ
         WljJtmMFpvfrnE1Ihaflx0uiDQEYi4sTGIW00=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287221; x=1797892021;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yBKZAptKUODIjJYOvXC6O5xqVwdK6ebWvCsU2khR/U4=;
        b=hcmSsHngOqLXUYQ+lhLjFyAM0n99vhpS8ieIpJEWgmnbWEHvmLllh+X/tfo9G+O+L8
         +b/8p1419fyFyIxXjPy1HsBjss07cU6UzrVmRIYAIONgfpckAeJdC4QXvYlqDnhcPgmN
         jFM4J4hS3kBht4bfviQysKJCUlvow5Zv5ZYfPECRp1Meae+ZBqyQnd4KWvDYg15wPOvD
         wuLiDKTPMaX8F/UkoD8XiLVIDHvIEUytgx+CrCezhfj6oD/ys4lptT3vh36MQA8VAmuZ
         KSGk8UJ5od7+ILI0nNm1qcCz+6L+XX3xwku7PetT7ppv6a4e4TiyDnbE2q1KziZPadNL
         Lweg==
X-Forwarded-Encrypted: i=1; AL+hErGWnKaaCsoRdiRvDpAjmtnK6M0mXQAUO01FMConw40+f85HufHK98rxPkM9tLsvkN7zYM4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhOLX45XTqJd9317iADVsVKX7mffLik84rv47GXrpVOpSyGgEa
	l1eVJvBJNjYt2yieUeXj7WV4blI8BqcT46rxGqZcF0sP0WMHXrA1SF0jI0WjqxU9Y1YHvrJDELM
	oftOIliU=
X-Gm-Gg: AZFdTZe3n4lC9H/sHIH3eFD2WUuJwOXBsmegwiHXp1oKFqsfHAKlRRizDl/uoup8i4x
	wXDavxzu26AzXmmR3L20oQaYvraPSHGviSAa6ZgsWKkqqG2cuH7ey87V2OXOCoiYI97wH3K/Lxv
	c2BggezZBdmBZjdjd+Qhp7Y6OP1zfEC+EDGVedqQh/h++elV0Xn5O3X+up+1u5MwHbSRPeWzx2A
	KypmirYdCBXoWE4F+lYTUKbu8AW8x51dpYG5qsIA0GU3eCHqCRIYmePSciqbeAOKnHeBzNWftvS
	FLhc0CgbMBe+C3XQVa6RLmQqxjlfk1V6ygJSB/DvAdWO9c8LStNM6lA8iDXxoB5BoHb70CuDu/Y
	k/gs6RPBTjduYaPYu7EP/vdeVuhtdvuRWdflkr/FS07jG+M3WAkvCFcZp72GNIP+Y8fXjS50rXh
	TsOdUU2U0597U5XG9TcHSleMjmirnA/cS8wDYovxfnT9YQbGBkC3otLRvSEyaIDgv5inqXMAo2g
	XeSSYqRplTRmttaud0FJukXimzrSOdaFW7ZuHIyfBsBYnJsLq1gcPUDiVRRUZ6CM6qFDTiyyRqN
	iyiU61KjZ3pAq3i+LI51cqwGuQcxPFmYedSuPKhzcqCNcZ6yAInuPRWvrngI937pEM12+6I6C6g
	Veyc=
X-Received: by 2002:a17:907:60ce:b0:c52:71dc:62f7 with SMTP id a640c23a62f3a-c564b34f744mr26242566b.19.1797287220926;
        Mon, 14 Dec 2026 14:27:00 -0800 (PST)
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com. [209.85.208.53])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a3ec3sm243532566b.37.2026.12.14.14.26.59
        for <bpf@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 14:26:59 -0800 (PST)
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so4258371a12.1
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 14:26:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFH4X0UHLaNlEf9IZ+dJcoRpZwKNZwy3sgw16OWFsvzTLWDthPyHhk5qglU2t23MREDM0w=@vger.kernel.org
X-Received: by 2002:a05:6402:1951:b0:6bd:304b:8cbe with SMTP id
 4fb4d7f45d1cf-6c7fa0b31a9mr33197a12.22.1797287219724; Mon, 14 Dec 2026
 14:26:59 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com> <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
In-Reply-To: <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 14 Dec 2026 14:26:43 -0800
X-Gmail-Original-Message-ID: <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
X-Gm-Features: Aa3M54pZPBhSkGwSiRWJA-OiIimz5LoQfy7cPs-pdhNU1cGf-yN56xeBODGFOg0
Message-ID: <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 12:53, Christian Brauner <brauner@kernel.org> wrote:
>
> It would be great if we could get this. But I have zero idea how likely
> it is that this gets done in a workable state in a reasonable amount of
> time and I'm swamped enough as it is.

I've wanted a "specialized cscope for the kernel that knows to follow
indirect branches" anyway.

Something that is more of a text grepping tool than a compiler, so
that it generates call chain graphs that are independent of
architecture and config options.

I asked claude to prototype something, with your "user copies under
namespace_sem" as a first hacky trial.

I'm expressly limiting it to our normal "operation structures" kind of
model for indirect branches: not trying to do anything truly generic,
but something that recognizes our common "VFS function pointer" kind
of patterns.

No guarantees. But I feel this is the perfect kind of thing for our
automated overlords to help with before they kill us all.

           Linus
