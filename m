Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611041;
	b=xgwkYj1ONlmc8uE7FfW/gBE9GFdzhedysuLwXbWMmncaHxGFlA775L1R0hHuUbB9HvkZ
	 BRmE5OGoQckSAI9Bj9HibZtofu295C2DMBelGKWFKa99YzE4EdSVgKNIl4eXrD4rWTtP/
	 acvJLdtRjZwn9Tf6lJlfB1uhiecaq5NfJ2wXhSgcvchTBJ/GDASgF+nyErXh8C699jGHe
	 prb9kyObT22bpQENl5+oOxu9RfOXCr2ksSC6+Kx8zUdDHqDCmbFFFNXIFraeuSNjddG3Z
	 rAuK6cCCtmEOQmkNBKQMNmKVvHDiClLshHI3n/UwAseWhwQMwz6e0uTxTUEMbH4RmXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=YGfNjb/y/Hxc+pdrNYTcXjJHV7SciFasccMtmcLyh18=;
	b=gb+lsUV8mJo5M/49/KWIZ/0yvjj2edDSmabGy27x64ls1T0AYgG3FfyDh96nbOVncZC9
	 Fm66VvAeIq56UJjDp1Nm8vCzkVCvcAdAT90eymrmrHSyZ7CnY/ZUMl96v8yM1cRtiyHny
	 Kg1Q63tXohcKW7cqnFD0W/bP4PFK8Jg1y5aQJM+2mk8oQ/WbucdGF1BiK0j+4iLPwzMnE
	 +PpJF39ktTg66ddVQyH3sjzZXffJhfnP6XkLQrCDXVlFkk5J2PC6+7GqQeLsoNCGNzWz9
	 G9V6z9rnsIutsfqltR7OGGk0lbDqP+mJRvtdvTQXfxet0n/jHVE1nBFVsShCH4Bn0QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="L8WDMOE/";
	arc=none smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 278BE606A69C
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 16:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 278BE606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L8WDMOE/
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f1cf7d8e5aso182416e0c.3
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 08:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611030; x=1798215830; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YGfNjb/y/Hxc+pdrNYTcXjJHV7SciFasccMtmcLyh18=;
        b=L8WDMOE/2xt2WYW+WAQZLdHNmgVtdvNEJb5ISm0Kjs+2pwoautqRXbelsoSlIl4iTl
         efPwbiROk7fDC8mv21Jz04203ClLSSEOUNNysiI5SAY0CRz5HkqANVQBXx7nM4Q0RXny
         2iXRCfSUSF6iM5a4PLPYUr0PLYbISXH2V+jBBpbugj3HQ5VY8+eJHZo6QYkob3YMj0RI
         h3EUmjPHrBAvlfZeBg604mpoGqOEOBNKVGBJKNPPjvu4ztXrQUGwrgBI59AJFv9+t2Zx
         MJOwsLEMQEqfcUhXD41iDUuONx6E3fxiA+dT18lnApZAsyWBi8VKkK63057jgukD2x99
         Mucw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611030; x=1798215830;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YGfNjb/y/Hxc+pdrNYTcXjJHV7SciFasccMtmcLyh18=;
        b=U4SKOnnP3ZUMdNH167kclUMQSyZVnFEgh+Yn3EiVNvPFMzfu5QgB1MiZqgo9A6bqga
         QoDSBFq5/L5XtQ3qkbKRixvcMC1x46Jnzv8iZJdq+kvmdBKfFnihHdZ/gQRwuHyGvfVf
         26eGaf1uu9ABB+ctN6CgiDsCs3v7HvaZvDSNvCjhOvAbSjGUl6UYUgMz/23eOjwe7/Ln
         MJ5XmR3pn5TWBg2yG2DqVcW4tubyT82mlfdemMP6WeBWrmTykxqgm5JUUCtgA8cNLHFy
         ifesjBoPeaUT++1iGQTbegFoKRDLRdgVZTJ9usUSn2TrpzZ8o6M3q24W/Rh4l2Vya9bq
         S7Eg==
X-Forwarded-Encrypted: i=1; AL+hErFlDCw9kH4dSoOEUzz8Dqs3R4kO5csU4h0eXwxc0bcPwqAs1egmfYUyHErvdAmVhVKHoCc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxYkeIFTmHxKrBYAzFqMUx+YalaNgldKsfsqeVQA1QZHrugP5l
	vxs1ggY9Z5fFjJoJ0AgzJUZkmW61w5lwohNdGwHTp2Ailn76OuaMUWIC
X-Gm-Gg: AZFdTZdWe9URmdx7IyqxUcfy0I/lLgEk6/+OgTyK8x/C1AqqSMs0eTF1Sg0nAuoO/QD
	mPkUUxKoziRTLyDqDlfKSCMpMDsQ3iGKX2zCB+CrmXfld63FfM7KVb2WjsnSucs0EJGxMpx+6YH
	lCW2/YrK5OyQ0dqRi4auGbXmdy0kjsP/QFkWhF5A0y66uNq7fTWp9rJ7GwD3+PHA6gkvnfIPLsr
	K+inuiN30fFO39y0dwq6kDE97Z+gcTIj4w/UOsTiTy5WfVaYfVrpedf8kpEBXpFO4XIPMzcsxfF
	PK3MD05M0dEXpSm4PvkCN5924rRXJwzlj4g0eYUrseDJ5jcsC94Z23UnMUAKwgWiTzwkKVQ+jbd
	8A6G7GL0vziTxUNfDAoSEOCXTFzd0SzpMBaqF4eY0ykob9ShCS/szFm1kq63h/It/ikXrmtNKZf
	MVaNOEhUvYBkIdRtEH8TSijy/bkZzb5HWbopmoaZLEyjoC9UpBnSHUTVZwCzKWl6QEEJehzaqZo
	f/pFC2yAUH6ivNmS4asoYENW3ff52L5zzuxWEF6LpB5q/yLYQzCo705q+U1uAOnQ5LJkMJVqI2x
	MKpJORvnofU6wdnXI50lkXb6LicMTGIE8mxPqdSZhG6UunICS8DD4pdHSRw+nonj6DP7cu1XOWm
	fRy/VyuDueVc3ULKF9+zPl7MH1Vg4gv+uf160RUusDV0zvQkBq4fEB/c=
X-Received: by 2002:a05:6122:1286:b0:5f1:c972:5f4e with SMTP id 71dfb90a1353d-5f1c9725f51mr1168117e0c.23.1797611029794;
        Fri, 18 Dec 2026 08:23:49 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1cc2e90a3sm704864e0c.0.2026.12.18.08.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:23:49 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 08:23:47 -0800
Message-Id: <DNNZXDNUC1BF.HHNHER7BQFBM@gmail.com>
Cc: <kernel-team@android.com>, <linux-kernel@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <bpf@vger.kernel.org>, <linux-modules@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH v5 0/8] kallsyms: Add KALLSYMS_QUERY_BY_NAME and
 KALLSYMS_QUERY_BY_ADDR ioctls
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Christian Brauner" <brauner@kernel.org>, "Jonathan Corbet"
 <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy Dunlap"
 <rdunlap@infradead.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "John Fastabend" <john.fastabend@gmail.com>,
 "Luis Chamberlain" <mcgrof@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>,
 "Daniel Gomez" <da.gomez@kernel.org>, "Sami Tolvanen"
 <samitolvanen@google.com>, "Aaron Tomlin" <atomlin@atomlin.com>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>, "Samuel Wu"
 <wusamuel@google.com>
In-Reply-To: <20261218-imstande-beiwohnen-entnimmt-732463346627@brauner>
References: <20261211013215.2443888-10-wusamuel@google.com> <20261218-imstande-beiwohnen-entnimmt-732463346627@brauner>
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

On Fri, Dec 18, 2026 at 11:14 AM Christian Brauner <brauner@kernel.org> wrote:
> [3/8] bpf: Add bpf_kallsyms_query_name()
>       https://git.kernel.org/vfs/vfs/c/be3b1d4466a6

FYI there is a conflict with Emil's
commit eb7f20bd44b7 ("bpf: Speed up kallsyms dumps") in bpf-next.
It's one trivial hunk in include/linux/filter.h.
