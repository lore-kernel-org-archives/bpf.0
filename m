Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376628;
	b=h6c0QWDNvzVqaOS+X/76Seu33evOOgPG5Jwy9cW0m87KA7WBK9vsGXfV6Fx6XTwr0Uez
	 6j35VAcsORJ3yy1sGDir1wUS5SNgWjEAe6nCR1XpmcITkDLiqGP71JPriw59CpqYfrPIo
	 OCUY5mepjp7JG+otcLhlUgN5Lvl4JTCtmXS23Efn8hrWmSp65ubvKGKewrsWbxCRpWJzW
	 zh95Ee4ivbePUDvvDXlFL1yuZhZvl1D89KoypyYxAiwzsAhJRZnthfXzjXUyxOjznKPyF
	 ENIq3afiVwqiB2+naoSo5lMR4yDAAY2MsVdwaMu9Ewtpt/XbvjL7S0a0WmBDX9d7yUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376628;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=A3EPZWnjZl5eZ/rSxc0dtZRtl9iLfpoGhOSXj+YDK/Q=;
	b=nEtYMyCgYCtVqoyaP9kzB+2LoL5CzUdbTefLvilKpjarKyXsWEz/k9ET2Suq1si2NtBf
	 zUAUGkhRbP7YrA40dBO9j+ZULDR0ujWefMzb6n2jnDVqz17l8Aft+T68sT0WoiV5uB187
	 WydOTMUJ5Ef9x2oQu6hhWuwGncnR+PDNQ2hhOXrQckrXGaBw2QwARN3C0TdTvx+tl+2Ln
	 7dL1uDlr3CgtWKhCnarAVkCcaP0XSiD+Vr6eY65i64DSdfgQYYvSklArRVmEIoPZg1IgL
	 dDE3AB9pLM6OVIOA9G0tzrlzIu1k+eE+piMhe4xvj34N55MHquATukVXEFoHcIUFLAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bJbGSsNl;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JAM+dN10;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF119606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 09:30:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF119606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bJbGSsNl;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JAM+dN10
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796376626;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=A3EPZWnjZl5eZ/rSxc0dtZRtl9iLfpoGhOSXj+YDK/Q=;
	b=bJbGSsNlR9Dck+cHkk6BPiAkPrjrjypmiA1CafBfNxc7fr/a0sGOwejvM6j6GwRh4CIsx2
	evJDNGCNtv4Yr1EUX4BfzyIdFRHnj2U1FoghoOXBqFow1C2eyr54tzMKWTpaSOs4vPSbon
	rjHIN/bZ8w/DV3EY9l7+8OF1nLOE2uU=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-297-ok3jk7vOMgWkXTp7FLSQaA-1; Fri, 4 Dec 2026 09:30:25 +0000
X-MC-Unique: ok3jk7vOMgWkXTp7FLSQaA-1
X-Mimecast-MFC-AGG-ID: ok3jk7vOMgWkXTp7FLSQaA_1796376624
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4cdb04d7ecaso548960f8f.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 01:30:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796376624; x=1796981424; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A3EPZWnjZl5eZ/rSxc0dtZRtl9iLfpoGhOSXj+YDK/Q=;
        b=JAM+dN10Lp+lhBA+P0G5Asw9pbkBO32QC3F1GLtOz71URYSwu+vj0ej263FK4AlWCV
         7SpqM59RonWELAjaNYAvTFsnWpV+LJJAjcfkA01fw//W8VnGGjH6YA2hEAaHnyUdcq56
         w6NyR9Yba+1K7z4AwF1I/nzPI/Zkx5xq9RbKzRKoHj3nWAK1WM2uDPZEe2VN5MAW3R9Y
         LUk9anPtGt4JQ9i1Fgw2rVkNM6k/mW72fLwHFQe6zrrrgZoAFFs2nqIJiRvOalG8/BLb
         9fcX+/7n34/U5Dvh6MaqHVRWqwskzykuxmqKDfMH0UN9QfNMamp2mCsShY8hLmhnK65W
         V+eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376624; x=1796981424;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A3EPZWnjZl5eZ/rSxc0dtZRtl9iLfpoGhOSXj+YDK/Q=;
        b=IrlVGDls0AJZYPd+/CuSvzv3AVLT6NIoN8+ikgxTRIQyo8XA9xIzBXNwweNQ0PQLtf
         rd2uZsKme7HfVClgMI1bKI7mXv0V2SBpdSw4YesQGiRsh1Yc9E7lQ0OERBZk/PBUPDoA
         Cp68ZC0/l7yOt8a+jAJuWZ/lzAwWUcOXGm7bJ73z5TWvA39Ab0EkyFg/xWvuaBdm++FI
         309QtrYNXIM4FEWWnCOiqovwN1S3o2b/HNSFP695w7xLFaQ9Cn8fJbVGNW9NWe0if0xb
         nhcCGun8csML7tXDg7Twu9QqoxlbenC84d53jlVXeGCWcOnXOCCaopDDH3Ouxv0IpPYL
         kIPg==
X-Forwarded-Encrypted: i=1; AL+hErHjPonYezaBgoD/trdQ0TZEHQXXonKqwfxeG0EINC85kcFyOd7QJmTYdvr/bFrLhijvTKM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TP6CZEomP+nGSkPQ1PofPEAA8GQU3K9UWbUokzUAnCcQ10L4w
	nA5FE6C0Ls65P1/NqeE9vpzlYP3v07ZKlwLXr6bGj4NosZXXVMFC9+8awRVgEzRAZR+Zv+rzN8h
	I/pb3kxYCopZkbKDOzD0NEl97up4BOr+AprF/6nQlP6DFMYsq566txw==
X-Gm-Gg: AZFdTZdT3FSkU8D+DO6O/aNg3lVmIo0yU8kZ6d+QDG57sFRsdoxECS9ZDk8Pmo70rZF
	YGUG8jfjyEfaDOw1y/yopwYmOeY0A8pgHrsnq1o7nmpMj5uI9GbiNFvEFzQVt7pm8WtknffHoXS
	GIuRZr5lvsYUb3OlPnJassMlz+amJmRM0trcwBo5fgR7q0P3Z/PfrF7rwjwl2WCX6ptsZ3owDZa
	pCcGmJPg2w7kl3UU84AShSziswcap29tDFcWTC9OYv4CrRcCZmkFlxV2UvwT4azMiQixCXxQe7o
	/F7wHVpxbkUB4HcsTRYFN9cGuNNx/lgBrG/LbBx8dg2fuaPIkQ4fwrRPow61lsvrycnZfcpxKhW
	yKhqVuA3o1BaEpvwE2jhbnEfNJwRrk9uk8G9wDX+1eg==
X-Received: by 2002:adf:e403:0:b0:48d:f464:6989 with SMTP id ffacd0b85a97d-4d1ea1d5a47mr1921084f8f.27.1796376623657;
        Fri, 04 Dec 2026 01:30:23 -0800 (PST)
X-Received: by 2002:adf:e403:0:b0:48d:f464:6989 with SMTP id ffacd0b85a97d-4d1ea1d5a47mr1921035f8f.27.1796376623091;
        Fri, 04 Dec 2026 01:30:23 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ac3sm3978987f8f.13.2026.12.04.01.30.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:30:22 -0800 (PST)
Date: Fri, 4 Dec 2026 04:30:19 -0500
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
Message-ID: <20261204042919-mutt-send-email-mst@kernel.org>
References: <DN9T701R1EG3.2P5CO3XIJLEQ5@gmail.com>
 <20261201192254-mutt-send-email-mst@kernel.org>
 <DN9U4ZGYM9RU.1E1JG2E31R76O@gmail.com>
 <20261201195613-mutt-send-email-mst@kernel.org>
 <DN9UONU9XA39.1482A0DDDYWDR@gmail.com>
 <20261202020853-mutt-send-email-mst@kernel.org>
 <DNASS50ALPB1.1MW0MMZFIKO4L@gmail.com>
 <20261203014921-mutt-send-email-mst@kernel.org>
 <DNBN9K27PMWZ.9QKBB7PQ9HXY@gmail.com>
 <20261204024719-mutt-send-email-mst@kernel.org>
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
In-Reply-To: <20261204024719-mutt-send-email-mst@kernel.org>

On Fri, Dec 04, 2026 at 02:55:00AM -0500, Michael S. Tsirkin wrote:
> On Fri, Dec 04, 2026 at 03:56:28AM +0000, Alexei Starovoitov wrote:
> > On Thu Dec 3, 2026 at 7:00 AM UTC, Michael S. Tsirkin wrote:
> > >
> > > I think I will just have to carry an out of tree patch for now.  It's a
> > > bit of a hassle but hey.
> > 
> > With that attitude don't bother sending any more bpf patches.
> > 
> 
> Apologies if I caused offence, and thank you for the suggestions
> at optimizing the monitoring program. I intend to forward them
> to the vendor.
> 
> I merely meant that until that program is optimized, and given a kernel
> change does not appear to be of a general interest, installing an out of
> tree patch or living with bad battery life on this laptop seem to be the
> only two options left.

... unless I'm fine with records being lost periodically.

And needless to say, should you have other suggestions, I'm all ears.

Thanks,
-- 
MST
