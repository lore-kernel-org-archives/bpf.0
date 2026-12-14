Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281795;
	b=cGqqUcBnA9OPUWhsrt4CboDk4KjRQp+FVh2ZYlfZCZveyGF6y9bZogn+iCpPfBbnAFwa
	 NB9hXxkhwcSZzZR489Qer0TJj/sMRgRFSttjt2Y1HGZg5i6lHN/dvK5RLlfvvEm2RhqCH
	 pHzPMdnJrtxy2R7bsnM8rNrfVV4wBi7mQV3M6BSWlJDxCVkSJU1T6wy2pXQJhKMUiNhlW
	 nSZMn2oY6SAYSJ6DehxGWQy81K/ZTq9h1TdRJdkKe9mVe/QWUa2+mB29BBkP/lCPdAP0u
	 /xtQNj0TJ9A35hGAdvmzegbqnLdrDgT4ohNfAFuMJK6cfosPuwuFjXLyAHD+vjUC/BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XkbeacOAWc1AFSp5b0casAhCvG+NpbVnrv6k1B32L8k=;
	b=Kp0Euv9CXQI/fiGtDQPv4L9bm4Y6ex78cbcQ8hdCguvbpef9qxPEvMbAUf1NXqejzSH9
	 ba0pU8wf73Snx/nYkLWKGrwOUZtawtatZ7ROoQKdptuEYpvXU+l3fNC2hZ4N99aWGUjIg
	 Yt2kLQEF35DVZ55kWzJXR0D+RwHldodz9k9f5zjh6khITg4eR8StGj2nJ0CUAjQn6kJ+t
	 nbSuNWA3+SV8bbw000XAjFT2pWzdi/As55wc8lnDzZGrSOGES2sa5dNJYsLxvkee8ei44
	 MfgibgZlzCJ69pSAydfqhwnwxH98DYA6Z0A/9nlRrBRE37TnbCAjxFFSpSe1qm/zjSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3EAuxBj;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1242C606A31D
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 20:56:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1242C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3EAuxBj
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd84544573so517025e9.0
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 12:56:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797281793; x=1797886593; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XkbeacOAWc1AFSp5b0casAhCvG+NpbVnrv6k1B32L8k=;
        b=X3EAuxBjDuTCMUF1UmsYQx6zBGBoBrVPX7OZ0mi7hCIZo6TruI0Qo4SIMKz2Rsq72j
         gsOIUQWa8vZbz+mNaQ9UlxNGOmZN2ZQiR4NvJBSUioKjNb+oejroUT/mOIM7PKswm7F6
         Kywv30R86JaBQjnZLE8PKtjrFo00PHpSg/ETdAkjUlyE8PWtLbGIY/z2Ue4JpW4YxZH5
         iO5bO5+yRuEDwf873yN6L2ud1V3lAOB6rsFVz2bCWgvVTUegyTes/2r8Rtf0l0xT2RbA
         ssjGkon3ot3yB94cHFrDtmvwIOsvc7l3MrvxbTN80N5BkciYQ/pa1iUN9m5Go71HX7s/
         EYIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797281793; x=1797886593;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XkbeacOAWc1AFSp5b0casAhCvG+NpbVnrv6k1B32L8k=;
        b=N/7trPmO7Vlau6Ip+mFaC1pxdkQdagTDNXcQC+nGCJVa5ApX/BlYJiba5Zb1DnnOFC
         W8fquOjT+gh42fKRFW0vdGHOq+Tcl94yUQcEcDUte62ctZ6MmrbsuBafUuZrw8tWwKA7
         l1j2M6OCT5ViMhGx8RCE/S8IqLdkcff+GnQxkMMpusFvhhCQLvZz4JDybQFTeVHzcMvd
         yxYdb4aLqRMm/bW827uIU5ABja3Qyp2LwQ8koLop8rV4tJVWuQTDInwQLns3Zv+Gxp1v
         gCtUtumnn+A/gzTts+Cnswrxj12aH+C3rUBa8bW4NzVtxoPSqxTHv2tDvKtOaoJCfwCP
         aYhA==
X-Forwarded-Encrypted: i=1; AL+hErGAm1bDTgmk9stOSx6iSgzEwDv9mhsADPp0Cv1nxFJVNMx4oLGycO1z9KA5PXs774DZLMA=@vger.kernel.org
X-Gm-Message-State: APuU4Z88XPmGiFQeZ7Kedty2xZObTaxUivl3QvihBsQjTvP1VLX+2yr4
	tnEyRTRQxkWNbN3WIC19Icjju3yI+rEPaZb1HeOAu8qVzZg0PFBhGJDZ
X-Gm-Gg: AZFdTZfQH2rS/OkUU9wdJKww/6cYx88rJ/eABAxP/lvOSN0QHLkloGaqxnZKUpqZ8m/
	bvWzizOmzM9jMcSUCzTO4ZPd5rOsk2LyRUreLkMA3FKNl19F7UjaRcpmspA27GGfCYHpm7k88Br
	CfxvxRwBqet9/GoUsNUOMjAsIiGbzlX8xTgPDweKoIHj68Q4LG0QhUVYnExMqBgEc5u1m6+s7Wx
	fPa0eFk511dlYP+KdczwshveFL6wQpoWQNel+skGsHVRCi3VS4f/N+yUv1LlqydY3Ybw0A1GVLL
	G2tWVHsQsZAaY5/keCh+1sMCYr3hZGoY2xtvhYgHbx2pCnRhaN4lQz1PhRK8fIWgNAfIje0D1DC
	Vq85pQalsjFWjgGjs0l3EwSEF8/7ehDcOc9/HelmyquT67VQfCz18KoSvc3xuSoJLQit3Y/1yuH
	MuEpePiSLLnlRP+lR1KV6GnfFFQkabibjpSouH1BW6tE3UYOg2ojggVOY2WPi1EQW8qCpyaods6
	RHGkGiy79yNza7PYYLVgby/vtf8ofk5XKyvCW7mFMDVSv4CywKN5/PcMbxI96AbruG4hB09oW2b
	XMfIWI5hGHixkkm6S+omxPfMBgZ4Jodevk3UJuUWumsCVvqu4ueqRTTVSgaQAUEUV5go+7xcURZ
	vBTnHmAbeEPk=
X-Received: by 2002:a05:600c:354b:b0:4a4:3a2d:15da with SMTP id 5b1f17b1804b1-4bc34d3bd78mr166173725e9.15.1797281793445;
        Mon, 14 Dec 2026 12:56:33 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e903826760sm388634f8f.19.2026.12.14.12.56.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:56:33 -0800 (PST)
Date: Mon, 14 Dec 2026 20:56:32 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Simon Schippers <simon.schippers@tu-dortmund.de>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org,
 akpm@linux-foundation.org, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 j.koeppeler@tu-berlin.de,
 wang.zhan@official-ui-1649037318.cn-north-1.elb.amazonaws.com.cn,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 bpf@vger.kernel.org
Subject: Re: [PATCH net-next v9 4/4] veth: implement Byte Queue Limits (BQL)
 for latency reduction
Message-ID: <20261214205632.2b2cb6d3@pumpkin>
In-Reply-To: <c4e8900e-0555-4d9b-a6e6-22bfe0574de3@tu-dortmund.de>
References: <20261213103051.48342-1-simon.schippers@tu-dortmund.de>
	<20261213103051.48342-5-simon.schippers@tu-dortmund.de>
	<20261213113716.51f50737@pumpkin>
	<c4e8900e-0555-4d9b-a6e6-22bfe0574de3@tu-dortmund.de>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 06:56:46 +0100
Simon Schippers <simon.schippers@tu-dortmund.de> wrote:

> On 12/13/26 12:37, David Laight wrote:
> > On Sun, 13 Dec 2026 11:30:51 +0100
> > Simon Schippers <simon.schippers@tu-dortmund.de> wrote:
> >   
> >> +				netdev_tx_completed_queue_batched(peer_txq,
> >> +								  1, 1);  
> > 
> > With the current rules there is no need for that line break.
> > 
> > David  
> 
> Hi,
> I agree, it is a bit ugly, but the patchwork checkpatch run on v8
> warned about it:

I thought the rules had been softened a little, allowing 100 columns.
And that is exactly the sort of line where exceeding 80 makes sense.

The other option is to shorten the function name :-)

David

> 
> WARNING: line length of 82 exceeds 80 columns
> #251: FILE: drivers/net/veth.c:1024:
> +				netdev_tx_completed_queue_batched(peer_txq, 1, 1);
> 
> total: 0 errors, 1 warnings, 0 checks, 211 lines checked
> 
> https://netdev-ctrl.bots.linux.dev/logview.html?f=/logs/build/1236171/15068454/checkpatch/stdout

