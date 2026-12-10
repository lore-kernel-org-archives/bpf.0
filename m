Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871402;
	b=iPvu/MxSvn60NZWR514QCBsNtDopNDTZnHhQfInpwyAcPrcPve6RQSJO+XteTCgS53Ww
	 Tau/tViCCkGrA4HL1L57fnA7gavRQbHQXHmDN5l9KsWMKhZ8uMm6ieRQUvQ70LN3Pgv6i
	 PkKDIo/Z8EMv2fMZcY5FAlq3dfHksvlytVFGKQa0HUhI6/nugL3JHiMlMuZNBxVe7vlvB
	 5tGoePhCsP7KdQgRXihCSg+uL2RxrdrDW8DEa6QIaHHtFgVSQK9HtgnXEwf4vOHwfAaOw
	 H2GOE+S+TOX4lcgGzGdK6WFauNic/3myIT7JKhnU+0yh4OvxmKdJI8czrvZ4xQEf2vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=S8Nymv1xrfIDebeEsfrBFwNxq5X4bmG3+lSDYTi9lGI=;
	b=3TNQYa90/EG8yAWyX935zdRrMP85SvFGddz+NrZbGXUR8lfsPG0+1cwON606prEY5K5d
	 awmQ57Bq4oL9HD9bm4WkzRsn+OzYpMhWduAF2qkX+6Xot7Cs/kMMNNlQFsHqJtSDnZq5e
	 lLVMkzRp0bz9t9WlYvpeZlOHY9pnz+SjeQ9hx2EHWS/RT3ECXH0vPHd91XOgk5xNOGagy
	 6pUm/7qv+Gy4qbSWCAQ+A2MFKeef8KLwvrYl3tOQIFFxK1wMKkCquZygAglp8RZuaW7PM
	 e10rJBhTS805CIQ/0iqvgfglskdEj5Ej+ZCKryd/IttYeI6mFN8Z0LrrIlhc57pxEUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iz4KfoNS;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E222C606A31D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 02:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E222C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iz4KfoNS
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso930488b3a.3
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 18:56:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796871401; x=1797476201; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S8Nymv1xrfIDebeEsfrBFwNxq5X4bmG3+lSDYTi9lGI=;
        b=iz4KfoNSjkTAtSSmY/93aNcCcXTin7QCgQDjWBUw8M9UXl+/mzbGmL9JnslAxEWoIr
         A7h5TrmSvK1Q9q3rZGzdY0L6TbMHT5Q9khS6q/731VUR3zDDXwpSSc9aY5wPWCQbapgR
         9oXCST64kcDQMO7Rsbm+lm7Ka7VIk5sOT0RmXx7leRuio1YLFBfI/IRsp3N3jaFJA30C
         JXq5UVsZ02ai/Gc0GxZBDFcW4GmvWuQKi+Sn7PJOn0xmAIJpmX1LgzdbtuLdCCzcMXOv
         PbQ3htsNjsqwMUHaGtjfhJoy3cBz659DxDCNSPIVo5zxayXE4vW1CBq2Tor7wWdxz4vS
         F9pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871401; x=1797476201;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S8Nymv1xrfIDebeEsfrBFwNxq5X4bmG3+lSDYTi9lGI=;
        b=zHZLCo5ULkvcXu15tZ1jYRA+Q8qALQzz1XugT2d/UA7b4zTXxLZBunuJ1JQoyuQyuh
         cliQk0pCIzV/Xq+aiEvvgtPTRRJkdAgJpkCYYdxUyXoKaKRtfb5yivWKO9pYb0aNY4b/
         NOMt4i97i65qqj6BjTt2iweBf67iBbVhxCxBkly8W/SBRwDJ388T52TakK1igFa922jp
         WsCW1lkhNy1SZ+FGyNQmtAc9prfqmR3yWMftyVve9gvPyS+Z+W/8p47+ydyDXlhpAgI9
         6GLVaO4zvNYecTnv5dcKN6k0VKhPuI9x2A9jj9SkhPIYsHxu1NqNSppz4Ac2KQaJ639w
         IifA==
X-Gm-Message-State: AB4q+uG1+HzAAnxi+XwCa/vFZeKZOpJgjuow1UpXuPepB1hbfMiI9R9V
	ipZ7UwK+bNrqLEDt2wJ8ytYZxKJ73kKHw7ZHuFJT55SNbwYbn49k/wLB
X-Gm-Gg: AZFdTZeuoPtjFgu7g6tDFG6wyoy+e25NdagL/nouBlFCwliTKq3hBC9hScl3G56nTss
	Y7CycmXcUy1irzXhjk2y/dX9rDL7xbxE+PP3MI1Uq3H711dMel2WD3whYPOz172fkCzpTNFASiG
	hMfL5+YGEFHixR8fsdcfSlfq2lsyotaUzHKlMyGWUqJq0J9Jdj6WnRcIeLVxUbpLVo2mO0y7/By
	MkTHrM/HHuFBVXGEHPWzmJwaRd4K9iMZjg5z4wIj3pWq5hVexoOnP5SEwdfB5tZHJf3Kv0Nx4zL
	UCSrpWSuyE+5BSazGL8KHUgCo5n2agL8/TsSUkSdP+rPhaxga5DNegh7x4aoEZky97wkPevJg6T
	eA7AWMkOt4s1bM+aaqJNaMM/3BmphIFa/c5+pfw72/8AhEeUvwS86t8bGW5JiGeBhyfpGzXOxLj
	fLtcN3322fyg2Y9mrxp9b0suMRZwM7cJF3c6Tuk7K5xFuJ3qJ/OyrgBTp3HdDCc8x3LrjXkqYBs
	400aN4iJinbqXqP0xcOAlBsChqxPlFV4Ax2d+3zGTkhnjOR7Nfkhpon95ztqaurkQfrHPr7axGx
	pOlTUvIl6wXXcjV1oaDd7z4xpyNYw9+8N6MtO5yPItoZMWbm7W0UL2WVbJYznm5t/2AKmPo8szU
	HKbdtW5jmh6qV/6L2ljHnhObwHEVmuAXoKQ==
X-Received: by 2002:a05:6a00:c08e:b0:8e6:e43c:a65 with SMTP id d2e1a72fcca58-8e6e43c0c99mr150400b3a.29.1796871400985;
        Wed, 09 Dec 2026 18:56:40 -0800 (PST)
Received: from localhost ([153.61.198.245])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc17c45bsm2858292b3a.35.2026.12.09.18.56.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 18:56:40 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 02:56:40 +0000
Message-Id: <DNGPR1KCSSAP.20D8GY5D7T1OT@gmail.com>
Cc: <bpf@vger.kernel.org>
Subject: Re: bpf: tail call in interpreter results in OOB stack write
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Langston Barrett" <langston@galois.com>, <daniel@iogearbox.net>,
 <andrii@kernel.org>, <eddyz87@gmail.com>, <memxor@gmail.com>
In-Reply-To: <CAJgWQAoKc=wUghUkbzJvNQs+voLH-MgsUqzDmtyG+FQeUpkeMw@mail.gmail.com>
References: <CAJgWQApi88Ad7cPOFLLFgCc9pk0CURQ8K5KFpxHGZeujn-x7qg@mail.gmail.com> <CAJgWQAoKc=wUghUkbzJvNQs+voLH-MgsUqzDmtyG+FQeUpkeMw@mail.gmail.com>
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

On Wed, Dec 09, 2026 at 11:00 AM Langston Barrett <langston@galois.com> wrote:
> Apologies for the malformed patch, here's an updated version that
> addresses the feedback from Sashiko.

Pls resend it inline with git send-email as [PATCH bpf-next].
see Documentation/process/submitting-patches.rst.

pw-bot: cr
