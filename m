Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797664771;
	b=efogw10oWPTU7EovvK0kIv/OBvkBIHkjImosl6HJRID7BTcve5sqr028iVN/DKDgpCSV
	 r+EkcFC35WG2G3/fShhnNxVntiGmh2wNLnM1l+4lWImdwKoEUb4ngRpuiz0uo2Qw7jTw0
	 pql6OxdfD4JP2iEj3fhObwhTXCPiU54Quc4ubaKRjQxYcd42LhCKGDdK+FEh0rg6jEv8g
	 kNozSukIQauGiE0eVSZLMVFAEyzB5r7JpV6svhqvaecyjX+9fUJY3PY72rjDseae/vJdd
	 w09rRl8jrBRIeLLZ52AX4wWteNryqswQFHsvWuyFsqOJy0kz1lHbSxM0R0F+xBdnyjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797664771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=4LbOX6mX/KgL3oszzlX/zSLpqXs91Txwyzy3LcIEcW8=;
	b=EnRH9w/22eIFRal3bToUBB5W+065AQOfbj88bWEvdMlDGJIBF7jynFHx5frmAZZ8/CRS
	 2SkZDp7r+xMY4dIWKuvw8dF5m2rBtPHzIPMKU/QNqGfpl0a4ogVu0MkxFJkyolvpTIxVB
	 gQULeZiTPgVPiXsVUp0dw24MuAxy52Y8a1DOqCaAF5ERDeYfnZqTtPHLmkFTw4p1MMduf
	 ys0l5WMd2thwaMre3PqdL5qJreF508pfuu+eLkdhhIBBtDPaUVtVagtph2mOchIUvXLDD
	 9ouSuwqFyZDSNFq1q1Sd4Cd6nj1x4FUPza9ceYIpktaQqX/qGtuZlWtclmfNID60ImQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y/wyAY3G";
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61212606A32F
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 07:19:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61212606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y/wyAY3G
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f03b2e8479so850136e0c.3
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 23:19:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797664770; x=1798269570; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4LbOX6mX/KgL3oszzlX/zSLpqXs91Txwyzy3LcIEcW8=;
        b=y/wyAY3Gv5ehGmHCnCiEMpC6UvoD8LE5fNviVNCHLcXptA6Dx8VcXEyuI/eoNO29tf
         SMExcqZjXZksoqMnfjHlOaZMKBD0k3HpSSW3aeFSisbjgq1019WiwfzP7rtmxmWwZhyX
         ZI0QFLosORosRuEu2Gz+hRVd5V6v/lycsBEOrrqi6G4g9fwCLaqie2On+m7tG5iQ3kuQ
         oCkQyaF4ZAvuiaSgU5ThuZnQ3qb6KDFEM3b2Z+KztXTHfO1Vzhv5omrarAv+DH7hEg+q
         Bt/pIbFlkzPoFEU+TCKdFAIQWRpy+SaOMT2hcHa9i2xGalKclNZVGBRz3hPVkgKD/HEG
         /cgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797664770; x=1798269570;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4LbOX6mX/KgL3oszzlX/zSLpqXs91Txwyzy3LcIEcW8=;
        b=q7P4vxUy7NkX3vKejDcVDUJCAdeRLqPe9pcwNtanfHGnbiZdO/B6VWP9pjDkC6wI+z
         VrxSmG/GurR/DV1HXlv05pFXN4a/zZkURyq6v3Mlikl1fx4F2mdU0uoPuOZlKUWmTOvc
         PzvHANaj9VkYZ9IyOP9QJ8ksOOKKp9AG4z9FCUjcW8IXJLJ8hYFQMu43fxNR8J434WOo
         0MAnZvt5lWgGVmrrhSc9Z8KYrGflQiY17uKzjv2QeRc1+cW0eyHwFn007yghMe0IBB6n
         VF07dRlaeZcOaVj5HfKxbCK/4Md8QwR8KmBeWfub1yafYv00qDrENCrv7FbmpeaZY/j5
         Sraw==
X-Forwarded-Encrypted: i=1; AL+hErFHU3Q5mmakoaABUIiqL7z6Xyw/XwhWq0n1kheQFk/aCrXjpUrep9z7+i+dV4oFqYxxHP8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNQ3mjj7sR7ROCVcSGfplbYMjg0Izh0RnoHZhd5Lu9DW9W0tG7
	K4714AWZGaf4ntbJKREUE+LVY+DCi8tqrJX9SVlvlov7sHpwqQOg/G7c
X-Gm-Gg: AZFdTZdJnZSxnV8TncUM2TKw7T/dR7QQ8afh0lHR2mJT1LLUQL6AsP5eY0ZdkcQqShG
	hZCuJxDiw9b4F3anaJVOakDQ0ZS2xXMhNYyAIhKTvXa4qIuoDBAOIcSx+fJCywBBG3h1VB40Yk+
	MTpBeUe/aB6DUwEXFNcCD2TSsJd8E4YgIptaooez0uJoNaGtfg5aOScgKDmr7ysyZn+Yk+7jWLN
	Z4Xz/3U+FualsE0wARoU1IeA83yp5SvTrpv1KqF8Y9jitTdJ8YkQnzg2OpuzTS4jV+M8eggWgah
	63FdgkmWixzdn8dLBGhApA1M4bb+ic9Atr/IHTDyPuoNMQGVG/TPd0G4S5I7m33cNTiFKLTi8H+
	ECnG27d7YH6EnoGev+dsLQdsvfudQeCDaqA+e0q3LMEbJd3iEXwOIIU5RRiflzflyqdgH+6x6KO
	iTtmiLxJJQhOLevMcj5rDGw/b6PznAyox4XCxaNT+DeIq7SL39NibOpZd+Ad4U3GqTkPHNSWxO0
	h8nNi0kXA3Z0Z+4mbpFsMHTmVjGns+xyFS7DkJatfXMTqkzwwSGYB20ucA3lYnb0QKSYd9xSxob
	+zuqelog6Eec62SXHyZV/dYBXGV26LnS9ki1GlMru5+4CBGMr5kekqH8zBJ6z6C+8V1F5cbyxGZ
	4rxJNovnQo7nr4iMQZEAzmoCGgI3UlopGNxIvYPjB2lSOPwtTdjXteek=
X-Received: by 2002:a05:6122:3d0e:b0:5f0:452a:7a14 with SMTP id 71dfb90a1353d-5f1d9cb5751mr162009e0c.9.1797664770101;
        Fri, 18 Dec 2026 23:19:30 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8e6543esm273311e0c.0.2026.12.18.23.19.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:19:28 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 23:15:34 -0800
Message-Id: <DNOIW6HT4TB2.DWSK4D5EEFRG@gmail.com>
Subject: Re: [PATCH bpf-next v3 00/12] bpf, xdp: multi-program XDP
 attachment
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Daniel Borkmann" <daniel@iogearbox.net>, "Nikolay Aleksandrov"
 <razor@blackwall.org>, =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?=
 <toke@kernel.org>, <bpf@vger.kernel.org>
Cc: "Jakub Kicinski" <kuba@kernel.org>, "Jesper Dangaard Brouer"
 <hawk@kernel.org>, "Stanislav Fomichev" <sdf@fomichev.me>, "Kumar Kartikeya
 Dwivedi" <memxor@gmail.com>, "Mykola Lysenko" <mykolal@meta.com>, "Willem
 de Bruijn" <willemb@google.com>, "Paolo Abeni" <pabeni@redhat.com>, "Simon
 Horman" <horms@kernel.org>, <netdev@vger.kernel.org>
In-Reply-To: <773ff81d-5181-4c3b-8e2b-a0ef81d5b603@iogearbox.net>
References: <20261217134102.1002987-1-razor@blackwall.org> <87h5gb948d.fsf@toke.dk> <d3d161f5-7c89-4fc7-a3ef-13cfae7777ef@blackwall.org> <773ff81d-5181-4c3b-8e2b-a0ef81d5b603@iogearbox.net>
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

On Fri, Dec 18, 2026 at 06:50 AM Daniel Borkmann <daniel@iogearbox.net> wrote:
>> Alexei, Daniel: any preference between keeping the tcx model and Toke's defaults?
>
> strong preference on keeping the XDP model consistent with tcx, it would
> be very awkward and confusing when mapping programs from XDP <-> tcx if
> from uapi PoV on one side the _PASS semantics mean _NEXT. That libxdp has
> chosen to establish such convention internally should not dictate the uapi
> side given as mentioned this inconsistency will bite everyone consuming the
> two attach flavors outside of libxdp, and I'd rather prefer if this can be
> resolved in user space on libxdp side internally; you mentioned this can
> be made configurable inside libxdp so I'd go that route or alternatively
> if you make libxdp expose new APIs for multi-attach case.

I cannot say that it's black and white,
but keeping XDP mprog consistent with tcx and netkit
does make sense.

It forces each bpf prog to think of multi-prog setup.
At the same time XDP_PASS being 'pass to whoever is next
whether it's next prog or net stack, it's fine'.
Also makes sense.

I'd like to hear more pros and cons here.

