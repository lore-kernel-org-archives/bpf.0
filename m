Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370910;
	b=BRUfbm177P5O1wYZs5ofr0ltcvT8/nypyvKLM5gpU82w69t/NXDhmEVudMNWOu9mXys1
	 VB630YZgTVCelEqwDGqTN5QGpoNAX5EJZcjTF+K7496vzn4TcyWMljM9aOBV7EQiYB7LK
	 1QHbJSTekaBOpko0DKs5tIUDa0DQckfubmpsLyqC2MdI/p2TWhVQsTuEYzDuH5sDxjyGB
	 QdYXujQxvqBU4NpMLlkwF0Em6RFN9nr1cmkL3qZaeazNCUMvY3nPXC1d1z1IF+TLD7PVU
	 d1NNyhcXPGuYecZJZfjFiIr+Q/fIDjmLh7aZRB/gCob7NzpZO4guf0XZmffZCloZciA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370910;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dGo/nTkGtUJaYkcY1LF0Z1gQa5CjzASj4sUzS5Qw0n0=;
	b=egRINu0irc00ugD2XaJQ4KxyEQWY+o+LEp6Egp4/F7E154q9LSSrhkN2OJKm/sXWB7iL
	 /ZWGtLjpc5BQtts7IVnWrvG2LruvHgSmQkAtXXzvkDPBwbVPEhJwuIgrv+uppWgxltoVs
	 JXWlhm2NBtq24tlQdKxBe/KzWw8lYqKOgLpZrevWq4iYqask1SSJmwQuH0Lp2yGIzIyOv
	 TnnC1/FT133DNIh3Ln7BtGSSItd4FaYzwDLwect65qusNWT6WJNIRoTEGFhjWs/TRHfV2
	 AAlYJiy/V3tA6/sPxU2SQidAkKnonyBZ0LuR9IjT84Pq7l+PwBYMogRIwDYKOLQgnyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="UU/blVNE";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="RcN/7NYk";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D40AA606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 07:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D40AA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UU/blVNE;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RcN/7NYk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796370903;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dGo/nTkGtUJaYkcY1LF0Z1gQa5CjzASj4sUzS5Qw0n0=;
	b=UU/blVNEZ8ALkAXn0ZriSwCrHEZwoYdq15t0Wka3I2axNeWI/RtQsc78/vg9NA125Wcxeh
	1cXF8L1rZFuBNs98Wmy0ZLcdyT94ZVPWayiy/4YIZRi3jeIMaceoZyIq31bphBC8v1vyE0
	tv0VH/EufaLDeMUPxjjj1oPh5BI46bg=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-660-HvFeEqYkMsaz8reM6c9J6w-1; Fri, 4 Dec 2026 07:55:02 +0000
X-MC-Unique: HvFeEqYkMsaz8reM6c9J6w-1
X-Mimecast-MFC-AGG-ID: HvFeEqYkMsaz8reM6c9J6w_1796370901
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a4654add56so3939525e9.2
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 23:55:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796370901; x=1796975701; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dGo/nTkGtUJaYkcY1LF0Z1gQa5CjzASj4sUzS5Qw0n0=;
        b=RcN/7NYk8K/QbY/QsdBL/8JwMTVULZXghV00PY387T76nqRweiOTOjW0TipGiejfBa
         efyf7B0DnYsQn5Dqq4gvmiHVXje4bdDLMejO99v0s3GTnaBoeCO9jZZhWu+skXgpHFev
         HLlCWkuxuG+0lzkykW2WajiHUk+SAYm3iCMRw1/L5BSAEY53UvZgMP8fiDvJWO9N6DVd
         ERdimxislo8QweInVQktjBZZ79X08uCnt/LWmT7x5gyhwsnwRQsdtvo8uKGCLHHlbcy4
         KqdBocWXUd6o6U5aKi2/pdsA349ibxEUMgy4xjvzIPOZ4ow/kuSM3Ae0lZ3NG5af1F79
         ZsGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370901; x=1796975701;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dGo/nTkGtUJaYkcY1LF0Z1gQa5CjzASj4sUzS5Qw0n0=;
        b=mpOP2XXzUsoiW94/SndNCnuXyoiU5eXi4BKFui3GIwG67JPeIJh1eRTb2KveOZdt2a
         IIq/LbucvFcjknHlIynksq73XHH3c1gneIlpdr+2GmBA3cA511SSs6Yhw+KMEwXpDiTj
         DgMJ6roErlwyUcOO0/B/EvymrnDym9IT9wUQNgEJxI1cps5FJG8GCwXcf1pF1Mn7D7ta
         70+mwE1pYPwQiGySA74/3YaEFS+TYDULwZ7wT/DIlUwvGXaWQzmfrHdi+DOqh60PwzOf
         fOosXTeph6O/Meg0wB+d5mrR8hgekJ3aupEnp8pR9o6bfWz5V6/LmNaAcMtvIDJ7TdzJ
         gpCw==
X-Forwarded-Encrypted: i=1; AL+hErF16h8GMMlUpI4eV6/oCBqc4IsQcnDMHHvthOYrk5VZxPvC2n/V6jHU4wcqGxZkO93ta4M=@vger.kernel.org
X-Gm-Message-State: APuU4Z9l1gL3QbcvP8neMkJe9rf2Gmn5M9yIjLQ4BP2GDzFTv7FXZWH/
	ZAlZzuKsewirF90AtdbMDmThS3PmoBwTlW9eLZNFXjKNwn5jQrV6IiHfoMhmdn3pqh/gyH7UXqV
	8fVfmdwcTZK6c4TbZZT+VQLa2qtYhqwzVviyj2cgACcaqavlDrmr7kQ==
X-Gm-Gg: AZFdTZeLiZtNXgdSZQ/wIB5OYnR2usaB98dbXY4yr2oIkfEZTzACM3cP0vihdIhE/rs
	0ofgm7VRmNpvBGVy1yT7qAldErYgkAt8ueteD3gUrF0Yg9VY5CdvyEFJXTyV+7K5ovYjS8pHOs4
	ljJyd83LnWJyAltXgFDqRXXSAiwJnHX1NG6XOdmWlawNGakfWi1M59UoVhE8PqfMgIju1kYV+Y9
	7cjmbeWZzGu+yMQYoR1LqHLT83BFALkd014UPM/P/HDkl1hJH3ATvj1zA0EmCZkfsDDRRbuF4AJ
	IoJ+Sbt6UE0LaXx1gG8rzrA4+pxh4Jf62RQb5R3u1P6l65rkV4d2AsFcP9GCObQSHovFfT5sURz
	AsXhkEAOpwCgZeilwHsnFqzlNsynQK4ILsIFrzFNvHQ==
X-Received: by 2002:a05:600c:4f84:b0:49f:ce78:356d with SMTP id 5b1f17b1804b1-4bbeb8f719amr19636635e9.30.1796370900678;
        Thu, 03 Dec 2026 23:55:00 -0800 (PST)
X-Received: by 2002:a05:600c:4f84:b0:49f:ce78:356d with SMTP id 5b1f17b1804b1-4bbeb8f719amr19636265e9.30.1796370900151;
        Thu, 03 Dec 2026 23:55:00 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea297f3fsm32465155e9.1.2026.12.03.23.54.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:54:59 -0800 (PST)
Date: Fri, 4 Dec 2026 02:54:56 -0500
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
Message-ID: <20261204024719-mutt-send-email-mst@kernel.org>
References: <5663e1035f52f0b358710721c1c77e5c73552a2e.1796135892.git.mst@redhat.com>
 <DN9T701R1EG3.2P5CO3XIJLEQ5@gmail.com>
 <20261201192254-mutt-send-email-mst@kernel.org>
 <DN9U4ZGYM9RU.1E1JG2E31R76O@gmail.com>
 <20261201195613-mutt-send-email-mst@kernel.org>
 <DN9UONU9XA39.1482A0DDDYWDR@gmail.com>
 <20261202020853-mutt-send-email-mst@kernel.org>
 <DNASS50ALPB1.1MW0MMZFIKO4L@gmail.com>
 <20261203014921-mutt-send-email-mst@kernel.org>
 <DNBN9K27PMWZ.9QKBB7PQ9HXY@gmail.com>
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
In-Reply-To: <DNBN9K27PMWZ.9QKBB7PQ9HXY@gmail.com>

On Fri, Dec 04, 2026 at 03:56:28AM +0000, Alexei Starovoitov wrote:
> On Thu Dec 3, 2026 at 7:00 AM UTC, Michael S. Tsirkin wrote:
> >
> > I think I will just have to carry an out of tree patch for now.  It's a
> > bit of a hassle but hey.
> 
> With that attitude don't bother sending any more bpf patches.
> 

Apologies if I caused offence, and thank you for the suggestions
at optimizing the monitoring program. I intend to forward them
to the vendor.

I merely meant that until that program is optimized, and given a kernel
change does not appear to be of a general interest, installing an out of
tree patch or living with bad battery life on this laptop seem to be the
only two options left.

-- 
MST
