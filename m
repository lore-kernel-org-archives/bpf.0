Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307667;
	b=40pLL4V5/zZywGh7CC8f5PeN4xwu5GslYYzEYORSbpZissggKzMRTUbas9FYXE3fpW/1
	 wH5BfsDVqgtOpVCudYHO0vfzHdy7qZm1zaoxZ2zQENbhcZ8aocSj3uz/tFzGxzm4/yoXi
	 5Pa5m9WEUU3n8V7JLiRoe1A2IF/n1dL5H8YW1LTlM3ESa51qno0BOLggP7KW52rCFQ6mj
	 q8fh4wSvO4mwIdmq275hMuy/RFgmAMq4kSflxStuucdh/Mx2l5Ly0Me/HphLCOEES3mQv
	 yQtRutjN3uTsGGx2bPaZ5FYbpGmRc0BrJhnF6mtwo38/2zdj7pVn5Cln0hno4x65IlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ec92T1MWsIHA8L7kMcpj1ga9YQjSfsa7bmifS9nToy8=;
	b=Npr3UPl8dT613gunwJdoP4Qo8oD4JeXBDQHRP/gh7zCr6z2l5+2ldRR6vTvL+3TW/quK
	 SJAga2y0wrpDLrnfe2Z9mFgnXZ7/pThn8sw/IcHI/RI8XdCvLyP3xSiMAzxz1uF0hwl/s
	 NywryC43IdR7FsUSm/+IJeGk2a+hEnYSRQNfjH9aP4CQ0h31vz7xJAOIXyeTRmJIiW6XO
	 Y8RPJeVkrv8iaEiSQksswwY9dnBMcpzGGuvimjPYR6Aa6lRKbdMPIWy7AkT7bvZvcWSwa
	 1jFcFseuHH+4SmfdXPYajxLXgn9Hcbzw5rjAvU7jUSbMsLvSVFN56rwVz60jnmOkRkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NhHx+NIq;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF457606A32D
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 14:21:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF457606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NhHx+NIq
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so114859505e9.3
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 06:21:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796307665; x=1796912465; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ec92T1MWsIHA8L7kMcpj1ga9YQjSfsa7bmifS9nToy8=;
        b=NhHx+NIqJpgWKjSapIAaqNyQe+dkfTF8XF2Pfk0gKW8vgTcJyOTWTjZ73Pww2Iy74W
         1fb0f9Hr7L8j0Bh1SoZ7j8CrJl1O3xRktdRYS8zdqIHAtzhzCx3wwWexYnKbywJfx3RX
         ApPPZLbiRA4v0KSVo2C0+JcGfimtLfI0Da6EnG8hJ0YxIPf+cAq9iMH/UftUUJgHxGGH
         FvVM57Fj1qrLxsgF7piBRe90lsILKbNwam2sLt5b8iZBxKdnh/FWVbWxwf71ib08G3Kz
         expbG1lHc/9yX0oKiuhlwbgebgBO30HUfDsTkriyJx9lvBFDIaZG8ycz3Z72LslUa5oJ
         s4OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307665; x=1796912465;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ec92T1MWsIHA8L7kMcpj1ga9YQjSfsa7bmifS9nToy8=;
        b=FWd1v/9nxDKhUvbsfoSSEJ+frRMPGGyN/lSt4XlGtr2xraLk3i+C35slWRcJubnp9m
         SnS58vy+hAbbrakxtP4Z8nat1dXwTICxXLJmNbphNUfORpTc7FgDbxurBJjDiOitWr4d
         IGjucuKUmnKXWSB/QV/Mhnp/+hVzzKwiB5Tvidw2C9kHmLSKDlewmeHCmhC5yFrmX4IO
         Ce4c/ILPBNJtZow++aTkEwm9Q794Yms60Lbbn9MSlY5UOU3+Cf5Dq8ytw/hLjTfYZkuV
         F0ChFJbhh+3e85X+4Jxb2JDzFl28gyeO9RbyAkWS07uFypp0N8PWoKpio0erOlxTwAC+
         FiJQ==
X-Forwarded-Encrypted: i=1; AL+hErEnBWZvA7T2ZDllrkp00bSq1PSa3N7XCv85cygoFT5cJ6jy3N82mzjpdqlcogyXgtbpVaQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9DTqnXBEty0eXtS7dySExyXgrd30QGvVuyGOpf2EV48uq+UNkU
	4uu916Yxi6xWrxe/yM2boOsXvE34/bzxnGxaTOUbD8I0AIg1tdgPQ5WwIWspcQ==
X-Gm-Gg: AZFdTZca2L9HQDuPnyy6nRxx+pWTZvaYbuHIip+e7gC0LlBOmJQpPJYIQgs4FEi7aRC
	KEsOeV9Y81PZRg/hWub4Boz8K0MiOdUSPM4RH7hLyXgKnCuHkNX6qRP85/sfnVmos0pZIPcD9Uf
	t6YP1YCiFtf8oGFYh+RbXudKBWk3DAJRbV6PGdO1fpXisUzwC9TChXPFXUXpmXze6EbJmVaf1o1
	Q+QRRqQrEq2/PUfcrbQL2EHQGRYE2aidQCLi5+j6egI0TDd3YEc6QB0JS/A6kPBceTe7sLNT8+S
	O88sEZWj1yIiCCj0SwsNGvXz2Itk6N04cv3fP6A+p25HqpbWD8rC6bstLCjPVXmQ4QbkXLuIKvd
	HimlG4edCMyyh+PImoZ3o2jBreNeWSna4QSL6XuTiHClaMu900d4EmnzxBtrYHIJldQ5HhF05Uv
	08syGK3X4mxzHtVItFuu+btNmn+24vIJ1Uq2hWklmL1YJn3RsS03m2wfk7o2MixFgImn82Ln3G5
	jmpbhUkujIDFT5lOgSV2fjfXQsz397dU3ItZcYI6pEpnmT2prGLaY0aQ6tBFAl7Py9M2IZKSK3y
X-Received: by 2002:a05:600c:4f4e:b0:4bb:6c71:b268 with SMTP id 5b1f17b1804b1-4bb8882672fmr894291285e9.6.1796307665267;
        Thu, 03 Dec 2026 06:21:05 -0800 (PST)
Received: from krava ([2a02:8308:a00c:e200::25dc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cea296f852sm6487136f8f.59.2026.12.03.06.21.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:21:04 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Thu, 3 Dec 2026 15:21:02 +0100
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>, bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org,
	x86@kernel.org, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Quentin Monnet <qmo@kernel.org>, Alan Maguire <almagui@kernel.org>
Subject: Re: [PATCH RFC bpf-next 07/31] bpf: Add support to attach inlined
 functions with kprobe multi link
Message-ID: <axF6ziLLbpL3zG8d@krava>
References: <20261202123035.10335-1-jolsa@kernel.org>
 <20261202123035.10335-8-jolsa@kernel.org>
 <DNAPZFULRRWT.3G4DOY5KK9616@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNAPZFULRRWT.3G4DOY5KK9616@gmail.com>

On Thu, Dec 03, 2026 at 01:51:38AM +0000, Alexei Starovoitov wrote:
> On Wed, Dec 02, 2026 at 04:30 AM Jiri Olsa <jolsa@kernel.org> wrote:
> > +	if (!kallsyms_lookup_size_offset(addr, &size, &offset))
> > +		return false;
> > +	addr -= offset;
> > +	return ftrace_location_range(addr, addr + size - 1);
> 
> gcc moves unlikely paths of foo() into foo.cold, which has no fentry call.
> An instance in foo.cold is skipped, though foo() is traceable.
> With the strict flag from patch 14 it fails the attach.
> within_notrace_func() handles this case since
> commit c7411a1a126f ("tracing/kprobe: Check whether the non-suffixed
> symbol is notrace").
> can we reuse it ?
> 

yes, I think so, it's better

thanks,
jirak
