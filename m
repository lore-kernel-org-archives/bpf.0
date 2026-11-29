Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795995340;
	b=WSQ2lZZj+dd6CsDdXQhoK9J7livI3mHRiufiCpRR/cBnAJoChenvJluQg/bEnQJaUyEY
	 qfSFKes49vb8o8XkgCD/R/LV0jxlvy390VCm2Eyug4wg1cdvE2Xnjzh1LtkE1kIt37P0O
	 IdBJauxxLhIXY+s+inoeciQ+y2btnaPVabHFiN0IvRACh6TPKcE/Aeibi82eMnusbFAhs
	 066gtDF+k6sEiRxJgmxi+x8P5s2h88m9bMQHiOVf61l3ijWBjzFSc9Jkho6H2so5n+ea2
	 UOvV9EBKOa80wo4hVKh0V/jY5ASP+VFUUFum25EIxz+9y3jkE3kGgmg2CS3+fcGJUDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795995340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=UTHdjcCmV1UkcczFe44RdM9f5YHOdBUS8ntIMI5PY/Y=;
	b=X0t4hl3m7wJG9EqjSq52Ioji332o3pYbUJtDMUIT7OC6Dtz6vgq09PZuVzIG1r8JoZkF
	 adlKWkAzssXJIsPWPMTYoq/r/HFY//mRl3DMrQzcpJgGilCAuwdt4uWT4YkOc2lCG7cHk
	 e6Bfh6+CnD6hlHI6WYiyhHjONymEv9cFxn3FpWLZOtWzP54Dkjm/OgzEbvuON972wtcAZ
	 ShLyi4Jt3WOZkWPUvQoIEE6gg2W9WNFn3F9SEFx+YIoUIoE7gqtflqexSVr0YMWLSEQ/9
	 Ub3BhIA77xPkQ02zwD9m+vb23h7gA7SdoUizLoerH1uRdyws3iAXbg/ZEy5/Ysq/1xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UygvswRG;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0471606A325
	for <bpf@vger.kernel.org>; Sun, 29 Nov 2026 23:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0471606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UygvswRG
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso3740625a12.3
        for <bpf@vger.kernel.org>; Sun, 29 Nov 2026 15:35:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795995339; x=1796600139; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UTHdjcCmV1UkcczFe44RdM9f5YHOdBUS8ntIMI5PY/Y=;
        b=UygvswRGJh5tau4UiOcnSXd9fLzidPM/d5ro9RX5Ao1qugykw/4MK9wJKyfDF78AIY
         SQvmOvRi7BLm9dg9YdteZBZWUie4vEgjhDHPMyC5GASyl6XQ8T6JOSDAzUs4m8C5syjn
         KPnhIaN1UM7ycSBvzF7I8WXtlHH4Y9h2fZXWR0lYIX/f2V6jlJ0QSA3OQgXBy9EwDXyG
         yJX+xPCh+ORdQNKT+erksFl/SjYHxRx5oEYnIok3rBqDhSLIt1+kG/EZ5NyVTOuu1WTI
         TXLUmE13mhF/x6HbbJexOSbWIKdYkCffQpEPq/WA0P6IcrQh3rqZMoC/3VhDmRjWhcRa
         yw5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795995339; x=1796600139;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UTHdjcCmV1UkcczFe44RdM9f5YHOdBUS8ntIMI5PY/Y=;
        b=QgtwI/LnSCTpfWRcr0sS2l9HijzygP9I1QP5+JmSSUqzPIk5ObsZsbhicG8KvH4o/i
         4n+k/BiH9plf1yamIZ7vEufoKudxcRZckLe6K9co+uXxLa7L4i47uTboFbxmHxSs1kgl
         ucWqe0kCm4I/P7zNfcWLMAzpAnVXH5m4XujJJyOXNK7wnMea27TNH3kuFJZCCPoFrT1U
         5FUqaGFujvrIzwV27skpLI3lFrfwdPWdqAwntq5YgosloDyTnP7tmf1/jerDvJ7xanKz
         iDZoBSvwmFLdNLWJpRFRiNosp+AwFwy13LmATUb7L9izGG7sjtVkoqlaZdWdHP2vXr8c
         lX0A==
X-Forwarded-Encrypted: i=1; AL+hErHykh4zIxorvMApNeVzmMhb7MPy3lxFRwWquYGn5eTJPVOc8hBg5v9TqOC0pukDZoyvOm0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VH9BAUfEZ7CGhEAAF2IIvXTYb8a555GoJLA+URkwvEBoqBE0F
	3RxunG3cuC/PCiXj5l8ESUMbAAh2ZNRIMnwMoLJ7lzJUts5qqoTewe3e
X-Gm-Gg: AZFdTZdlPdBev4Lkapmrr6aesrAkABZ/yNywi8nTSDuxftcnkl6wMJIwIdS8a2O1t1i
	dIIBEBdXJDJJ+jy43pcwdPa8j9pgFAczUCDAZ/cqN2lKnNzsohmEgxI+zABeaXoslW6TPjafcW8
	fdtY4uhmq/KokxDNVJk6NsjA6i7dvdPaTizXl2sSqB/bVHqsX4ZlnwUSW2K/I+2JrIgu2mIC/dG
	+nTvVeCIaGRQCDO2JbkTC2fdwr7JaR6CCd1UeYx+wJKQMz6h6xByEfyfnxiz2yF91dExPMAh0gM
	f8zjCGiAL0BT9ZX1OS/bc/p3ec/zE6itluVpGvyqgd8h4iGu1EefNgiFXFy3VRA/RfytgyI8R9a
	od5T3o6n20onL5DaLOUGZ089AK8i8koZw70/vU28Lw/gYDDfj0NhEeNIfnCr7joL3pAI9CbZby9
	NyFnr1crrd4wJ4pP3K5nP3SYQpohix2VHieTa3UebLZjv+hZCt3NVQcgRU/QONrN540qtCiaqX8
	usrAiZcwurXJiBeTbOQya0aQmZqqCP5jfdzcdRhSWaXDKUQ+8iFB6OMUGjhZihMOlRhYhAEJ2Sl
	aJriwFdIjPmuIW+X1AWNJhVfkO4S4nODdw6qnW5cn91TKz15mOdIeeChGQ3nwBXTd1bOZAr6GJZ
	rU0skxUkgG/L4xHia0ox6sSfjPsS3E+CbGQ==
X-Received: by 2002:a17:90b:4ec4:b0:3b4:1926:9e96 with SMTP id 98e67ed59e1d1-3b41c8ff5b6mr29863501a91.35.1795995339022;
        Sun, 29 Nov 2026 15:35:39 -0800 (PST)
Received: from localhost ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4dfbe54a2sm29879553a91.17.2026.11.29.15.35.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 15:35:38 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sun, 29 Nov 2026 23:35:38 +0000
Message-Id: <DN837O4KWJ5Y.1LQ3W9CIXP2FK@gmail.com>
Cc: <netdev@vger.kernel.org>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Simon Horman" <horms@kernel.org>,
 <bpf@vger.kernel.org>, "Jiri Pirko" <jiri@resnulli.us>, "Victor Nogueira"
 <victor@mojatatu.com>
Subject: Re: [PATCH net-next 1/1] net: neighbour: skip the stale dst lookup
 for a redirected skb
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Jamal Hadi Salim" <jhs@mojatatu.com>, <willemb@google.com>
In-Reply-To: <CAM0EoMkHcEp3g2zmwU8reyt2MmiuZFB8O9wXkeWFsS_Em8v6qQ@mail.gmail.com>
References: <CORE-J9UK.v1.r0.20261120103344@mojatatu.com> <CORE-J9UK.v1.r0.20261120103344-1@mojatatu.com> <DN09UU4NHKLV.29WR92GGDPBP5@gmail.com> <willemb.22774a928906@google.com> <CAM0EoMkHcEp3g2zmwU8reyt2MmiuZFB8O9wXkeWFsS_Em8v6qQ@mail.gmail.com>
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

On Sun, Nov 29, 2026 at 02:39 PM Jamal Hadi Salim <jhs@mojatatu.com> wrote:
> This is a bit confusing—what is wrong with the code as is?
> Unles you are pointing to what Alexei said - I believe that has to do
> with the commit log (and not the code).

Right. Only the log. Sorry about confusion.

> Alexei already acked it despite that.

Yes. I think the patch is fine. I don't think log change deserves a respin.
