Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795887165;
	b=rqPS/WCEMrZ3tcsPSb50RzQhv4f5ivDwxcpkbclA0uO2wbLHQCjCiSz/wpATUnbYgr6m
	 y6Hyv+43tAtpNlrMjjig8JF90JniC8C1xsY+QTDE77Lru7+0NoURlpvULFH9FxxqqI4aa
	 D0mMqiKnw0uQpezfnhcFV+G5Ox1xfe1wpY5KdCZ1rGbhZlJm3hwlt+h+wWTIeonS9O4Ms
	 hAxh4h+oo6lxOwNcX/Tp+xKvMhu0sIRKfXTv33g3Iy6k/5vo7WCo8z6q1zrYAoCqmn5yf
	 XcFJOzegu2ztIsjO7we1QbCzjAZoxs3wr0109vo9O7Hr/gTcZ0udbt0mW7ATGnS2SYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795887165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=EE1Y5gerF2nKEsRKBd6FZmcNXhQGCys0LpPLg62p68o=;
	b=WYGmvJ4rzIo76RDIKCrDjkdwsdH5f1Hwclq+sVOZBlz+TniB7v7dumJ6CEhRZl50JjX1
	 0Kt/7RHLCQMotqH+IrFiOp53oHzlPC97lQ6evLAfNUPqSaFYcFI6jeA4BRELDuh4BtP9I
	 ZCgX5ZbaM1OoQEl9uSrc2dFjEk+ZT2c/PofpRMijAUur00zMSKJM/rsIAq1kqu5jxGmGe
	 AcjjR+JIWOfMIOC/6SWER+yihYrfvAe/iw7TNUBeG/C+KsOjkUasWnkjnDgM9U7jEfOji
	 uTL5mXaE61ms1SWruUyzC/ZRPbHzp2SysxacNNkwmpE6SwBTD0SoK3iWOWISEO23MGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OLAvHqkB;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D41606A326
	for <bpf@vger.kernel.org>; Sat, 28 Nov 2026 17:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6D41606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OLAvHqkB
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8ca6a12efd9so3295360b3a.1
        for <bpf@vger.kernel.org>; Sat, 28 Nov 2026 09:32:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795887164; x=1796491964; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EE1Y5gerF2nKEsRKBd6FZmcNXhQGCys0LpPLg62p68o=;
        b=OLAvHqkBokAL5GiuDDYrxtMrigEPFx4E9JBnyh3Mx1e+I6GyJmI4mhqGSyGioJ3bwC
         r0XTP/OEiIfdmQllQJ56zOxzuh+LWwRkwRFEbXTstvQh0d7pjpBB6+PLm6j2p3IBmxpZ
         UV41++sLky3DJ2MJ3qXjmPHJx5U7bOIvIU1w6wd9lOJhvwoipPmDrSWuLcwgTjDksIW3
         SY3fS2y2HMxl6pwZd/HtYhDG98mxruU7hvtfqRSdRO+QB8nCTh4Q0rhBJMPkujedZvsV
         Zl5WFRBn+pDYCQHEPmaCICkGrDYbl94oPnHoJFlEFL91iwx0TvJl7ShlNsly9Z7nVL0b
         bSgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795887164; x=1796491964;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EE1Y5gerF2nKEsRKBd6FZmcNXhQGCys0LpPLg62p68o=;
        b=hHE7a2AfdxBy9LTL1DcmQzdaykQNKHUwmfYeOJ37YZ/371NyRXMnh0YZ09gtZYknEY
         IZLrsAiBY8KUd/kKohRcXbWE1MvslDeyISKbpM6bEyfcig9sHvhHoxNDil16MAFki2v1
         SJJ+WtK9W+gGRJib9IfvtVHol/FTQTW10qDHNruc8ksS6MlvIVN5vS2ztBtad/eDNUo7
         dXh/nu6fiTinDW6l4zkhXs0pVwaOmsUkG1FqOVFbR0IqMModRw9nfWUt+rsBOleTss84
         JbS8fIexBnOvPdHSQCQLPnkG73lme+Wft3NUI7V7qHgOthBJNxJJ5IB2UfAmzT3F50zh
         6AgQ==
X-Forwarded-Encrypted: i=1; AL+hErEf+MYqs3Exo52WwiLHR0mGhc25VlcNTvmJs9iaUmmEZ0l0yxfWTPzSphC9IUIW5yFTIPU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8GDvyb+yJbvAB22UIRiJJlRjVyGPnmfxJFXR41l+Q5N4W1iCvP
	jK7fV/ZfG3O8tyt4YTenXBK3UOmReCfuIyT+zu+/hOnP/xAmkeCVvCz1
X-Gm-Gg: AZFdTZeK6QGGSUidCL346iIC7W3Z9gNYtAej1+DnigRfHysdWv8OxKQxodHVOnPKAoP
	GdVXj9/0g70zn7G7Hiw2dTM9lEk3RMGmasAotF8EqNRICuNykxw8ByDVzcdQ2rK8sLCt7TwoIYv
	DG5WLXc1zc1y/ChBOypCyNnpsdhEl6AdAw2ZdTF565ZshfO6O+vex7mDEz60xfy9Enj/Zc5bmsv
	WR7YG1yQahJ6FioNdC79WusnfCRfyI5Q8UqL0nEY5/SaJbFWqvn/V6jXw7yReD6AjyJKvVV7vEj
	07oHlBV3FkdPh3Y0yOeoi815L0wqXkFohx4EX0yZ5Tf6jTfqLDy4g4WVKUL69ruBufVHw8zx2l4
	qPUCRMMaIvrs/N6rLoGZSIDR0SkNhhVP33urf4KHJnpFq1bXZH628zZSVyn3pzkKfJn6seuNH4Q
	n1W6g7mq3BPXN2vXViPnLDDd2khEzFoWbcrci3ce1JFjOd3kK/EChLDZA+lUMI3yvokJIsMAe3V
	/aqJTxwdoXyWCK4sktItaHveGrYh9ElDs8TBgoRdfD9yFsMuBdkPUh88kSKDLlVMdmvYjjLerED
	aLNQ0KycyT3LJ/nj9qdYK8pymBEquqz2k3fJnQygGjqGUmSZE440WMFdLiq9J6qmGGTTh0dMfj7
	upJIpIOqLKWjtxVRHsogTFbDunRdExaSOc50=
X-Received: by 2002:a05:6a00:1393:b0:898:f575:7bec with SMTP id d2e1a72fcca58-8c87bac509dmr25315883b3a.17.1795887163549;
        Sat, 28 Nov 2026 09:32:43 -0800 (PST)
Received: from localhost ([153.61.198.255])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c89dsm14400207b3a.13.2026.11.28.09.32.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 28 Nov 2026 09:32:43 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 28 Nov 2026 17:32:42 +0000
Message-Id: <DN70V8ZRD16P.T4W5ILFX8D9J@gmail.com>
Subject: Re: [PATCH] bpf: defer reuse of LRU hash elements until after an
 RCU grace period
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Zheng Shuhao" <viennaoffh@gmail.com>, <bpf@vger.kernel.org>
Cc: <daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <martin.lau@linux.dev>, <song@kernel.org>,
 <yonghong.song@linux.dev>, <jolsa@kernel.org>, <emil@etsalapatis.com>,
 <ihor.solodrai@linux.dev>, <john.fastabend@gmail.com>,
 <syzbot+542d2bc50fc9545a27d6@syzkaller.appspotmail.com>
In-Reply-To: <179587316462.32208.2314387285324230199@gmail.com>
References: <179587316462.32208.2314387285324230199@gmail.com>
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

On Sat, Nov 28, 2026 at 05:39 AM Zheng Shuhao <viennaoffh@gmail.com> wrote:
> while BPF helper updates may still fail temporarily. Is there a simpler
> or more appropriate way to keep an LRU element's key stable until
> existing RCU readers have finished? I would appreciate suggestions on
> how to improve this patch.

No. There is nothing to fix.
All htab maps reuse elements without a grace period.

pw-bot: cr
