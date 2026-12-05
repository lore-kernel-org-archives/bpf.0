Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428980;
	b=qqYqa/msUxATEQHgULOC6ZvH8JvXm9PGKRaPqfyYYWgxL3fn6xaovvD/oiy4GIy/vdiV
	 8fT4yczjEMpX5bMC7OG9OVtPKN2+S7meY757EVuh5eObdckLm2cjTfW0z6HV+Lq5cYM0X
	 F2g+gHWshpsiA5yjXv3In6nm6dU6snGPUDDl2OfjsLe7+Mtz4SjgOm1fvD86ap5Vd1OKz
	 LmoTdG1Dw40zuScU6ZunxLSJZNCwbrTqkFY5lkgUHTi0GflrQ6agpn/FbMoZRM1YsdLNx
	 tGYQmh6QA+zPjIGnHHyjuZN3thlsxPotAmAujCerRM5+XRv6hJiMGfmP+H1ByYaHgJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428980;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aZK7oc2/xat07ku1q8d/SPkkqR1MPJrp0dlbSeQsEgU=;
	b=ZE/hJe0Q7gjXMi+3peSuzJWtFb9ZcrZA6mz2trVJ/TzQgFAWb3dPGoOtByCvEZXjZbWr
	 WdCfXLyKOp15FEOCSDyHF3Ttkwb/Dx2tuHmDQn9Nqjlh579ZxWyU5WQOSfY/CKrrgugm6
	 7OKT8Z/O+Jr5ls79sJqmhBMA0/kRVh+Q0ZmT5Pqn0GlLnuGMNb4WXvKvBIKJcIsDW1E5L
	 UKL0/hn2Duf7z1Z/Y5CHTSAtpi2TXRsb0RWfrZv+YIOo2Kg2oFfrNpc0ygsA+qM73a5wE
	 JhCubcrQhxJdI9T2y5YJmyI8Ve1X38FT2MAKh71hD04oPWlGmbqWSEvbbK8FxqVTg8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JoxbLmAm;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GC6QxEoc;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E51F606A322
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 00:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E51F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JoxbLmAm;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GC6QxEoc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796428978;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=aZK7oc2/xat07ku1q8d/SPkkqR1MPJrp0dlbSeQsEgU=;
	b=JoxbLmAmjOJMauSUrBcNxipQevKBhIUc3x/dXos+RXAxBtiFkzzzeFCIWHuhoy8ZbV2kNQ
	7TuitQ48qHL8dtZcoJmuaWEifkJHbW2YHVVsFRjsZGHc8rCrWl4KSqVShs0uLEBdiE8HT4
	YmYfsQz7y/93dJ7zdgQy0TDmWaCrzy8=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-107-HgNcn0z2MuyuMBK6TN9FlA-1; Sat, 5 Dec 2026 00:02:56 +0000
X-MC-Unique: HgNcn0z2MuyuMBK6TN9FlA-1
X-Mimecast-MFC-AGG-ID: HgNcn0z2MuyuMBK6TN9FlA_1796428975
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bbb2a62535so9872595e9.2
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 16:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796428975; x=1797033775; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aZK7oc2/xat07ku1q8d/SPkkqR1MPJrp0dlbSeQsEgU=;
        b=GC6QxEoce9kO7BBhWHjW9CU4kFRFRWQs2Sv5ii65TpheYtX0S7tp/nD37bQtRLuU/q
         JK1WfaXsWw/Xmph7KIo8IMqtTr49lbHF1DTGSVidhBr4nrn1Ao3ZX9wo1VC+WwottsZ+
         oj0hWo5b4jqjDNg7D63//1U5YWhYxlQmoXSanN0NIsg6VbHQfR63juVtZ6l+J8P/gtgJ
         mNlxeQBOJP7D7acqwApWho1upku/cLC/FTMuLgSnscAHzJAzlpMxNYam+E2EM8WCZxWv
         szNq6WfeBTu4RdPhnnBgoYYJ098/4jKg2hwI7Z5RM/i+NMDmXMY1x/unC4lxymVyKrE1
         ouiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796428975; x=1797033775;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aZK7oc2/xat07ku1q8d/SPkkqR1MPJrp0dlbSeQsEgU=;
        b=UGJWY9lBB+HYVAqT+nOKyPZzdifo8I6nHlKRztJqcuKZUdVfpMyRpJGyXNzY00sNOP
         o0MaYmDG9RyETkXdaieB397bLOY9veYr48D75M7xbsyyWSmykvNfQd65aG9rQAoefxw0
         H9FTNcKVU8EkfhY12oAc0v2rqEk+gvb19G6NCCj7KxfV7Ogzucf95WNchzjlw54YmmQV
         bPWVcgFwo1amsMOlGwpftOYFqXSiILjLXiYk2RzbDM4gETO0aUcTrzKRDGDWGKtZQoYp
         G/AtskKobh/C4+2QmFZC4BVgvA+YmBbbsL0K/tlRiPaXABHlLmzaXXdv8aAXQNgowqmW
         p3Kw==
X-Forwarded-Encrypted: i=1; AL+hErFIl1zLIniAb6OAIlZbaNucVsvdmHWWfkTl3PEgiIb6jWnE8UldXlmPw5YCZiGzbiemtIg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ao/wUmbP9M0SXjl6G0lWHTLswG2QtCXCLWzNnL3Qsi8gj3NEx
	go3tVDWxd4C/d7gRVvRdtguBrLoanA7kxpinhPF8iYHWOR8Wfyt8LpX6wlswua1pjpAULEp0Pja
	EMU/nRaiJrHpsFzKFv5FHy38BZ7fytehLJee/BZIpeh6uHyJ+q4RNdg==
X-Gm-Gg: AZFdTZcONBWUQCGk1zn6wC/HQN6d+1QZac0AIlivslNT8BcsHjbM7VEAHBXBGEnUT8m
	13MmKLaXYPFm04svOibSQTXMBsqCqxJw5PwZtDmjEC7tkFlJClM47zAp872hD7ZpyUkp9oIi74t
	CnRV3fXkkQU6t89H3dDO3OGL3TUBLcGAFmELE3djFFoQPUTGO0jN5ubUx2l7t+LPuuD9wMogsG3
	xuc/AU9BAGm1qnWbVJWWKUHwrQsRqgqz9UywKbAHlLuzS9d9QVSrv9f+tCIGUD5zSvBxSgBKyLs
	eMXJ/2AocBo/MUVQbkadhZkOFZIjhyf+8jYnorix2M9GfVMqeVwR/h0mwmeid7s/i+vcr00r457
	aGDRnV0oxAnmO8gCbo/N3f2BfeeVg6vJJOJaXFLBpEmk=
X-Received: by 2002:a05:600c:848d:b0:4bb:7007:4a5a with SMTP id 5b1f17b1804b1-4bbeb8d50f9mr67677135e9.23.1796428975416;
        Fri, 04 Dec 2026 16:02:55 -0800 (PST)
X-Received: by 2002:a05:600c:848d:b0:4bb:7007:4a5a with SMTP id 5b1f17b1804b1-4bbeb8d50f9mr67676655e9.23.1796428974929;
        Fri, 04 Dec 2026 16:02:54 -0800 (PST)
Received: from redhat.com ([2a06:c701:73fa:9a00:793e:eac1:d749:dcc7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfa05sm8385040f8f.35.2026.12.04.16.02.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:02:54 -0800 (PST)
Date: Fri, 4 Dec 2026 19:02:51 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: linux-kernel@vger.kernel.org, Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>, bpf@vger.kernel.org
Subject: Re: [PATCH] bpf: ringbuf: add wakeup coalescing
Message-ID: <20261204185630-mutt-send-email-mst@kernel.org>
References: <DN9U4ZGYM9RU.1E1JG2E31R76O@gmail.com>
 <20261201195613-mutt-send-email-mst@kernel.org>
 <DN9UONU9XA39.1482A0DDDYWDR@gmail.com>
 <20261202020853-mutt-send-email-mst@kernel.org>
 <DNASS50ALPB1.1MW0MMZFIKO4L@gmail.com>
 <20261203014921-mutt-send-email-mst@kernel.org>
 <DNBN9K27PMWZ.9QKBB7PQ9HXY@gmail.com>
 <20261204024719-mutt-send-email-mst@kernel.org>
 <20261204042919-mutt-send-email-mst@kernel.org>
 <DNC7WM60THPM.17F6U8MGWR3V0@gmail.com>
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
In-Reply-To: <DNC7WM60THPM.17F6U8MGWR3V0@gmail.com>

On Fri, Dec 04, 2026 at 08:06:57PM +0000, Alexei Starovoitov wrote:
> On Fri, Dec 04, 2026 at 01:30 AM Michael S. Tsirkin <mst@redhat.com> wrote:
> >> Apologies if I caused offence, and thank you for the suggestions
> >> at optimizing the monitoring program. I intend to forward them
> >> to the vendor.
> 
> Is it falcon? Known issue. Get rid of it.
> It can consume half of the cpus just doing few parallel linux builds.

I know right?

> > And needless to say, should you have other suggestions, I'm all ears.
> 
> Did you try cpu.max? With systemd:
> 
>   systemctl set-property --runtime tool.service \
>           CPUQuota=0.5% CPUQuotaPeriodSec=200ms
> 
> or by hand, "$MAX $PERIOD" in usec:
> 
>   echo "1000 200000" > /sys/fs/cgroup/<cgroup of the tool>/cpu.max
> 

Yes of couse this was the 1st thing I tried and I remember I run into
some problem then as it could not keep up with the reports. But I don't
remember what happened, exactly. If you like, I can try again and report.

-- 
MST
