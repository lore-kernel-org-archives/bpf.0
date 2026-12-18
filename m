Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589426;
	b=VKGHXtxY0a2U/ARjWi+nlMHjWlW53arriFcRcVR5HZ80TJkS0EkmA80/ke4cWBZycKyI
	 TRLNvdrr8+J64eTD94KcrdP639FJfw8cC1gJsMemJO0sbLOBLa2OTYE7hzPKqj+MR8Sgq
	 I2CVjzINUIjd2MTnGBPVQDtXtL4dcnUXNMwDThShQ7J3xxjDo9xbz21K9SjSKI0IuZmqH
	 GwVjBMy0lX01xbg8Dd9gs+R7SSk37m/QQw12JUGgagiH6Bi9jw8J6/HrxxFscm9eaXsdi
	 tUg2HW/gNN9APeFFuWQBVW1eG9PWm80SxQJrHPJaPLa/fSg4UtlJgK0DCkCP2UY+bTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589426;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=iR5NzGyZg7oZ7WoD0ToNfe9LwJfk4gKYLXnyTYbbxRU=;
	b=0ydCekVjM6u+SZDb+6y8Vn1MMFd2FZtUTkJYnfoHISte3YhBX00NJeMzMiNdqpGYUZWA
	 OXDZ5Px9Nff4cxrxE+j6LHIVH29usdTTI8j5PIiDDrjtox8fMmQLA9MzfO8I2YofKh6f7
	 iouHGOUobrSt7mxmXjDG1eRdOVV1JI5YmaOQ7qcC4wtHZId571wy7wdl4XS/mbG7K3Gdp
	 pMGRx8mLOa5f3CSK2m6tSHT9Fr8ESWK6+nGlJY+1plYdk7tElS6DGEfceyhp9u19PqDKq
	 7VGVRVmgzS2x6bHIgyQ6VA8jIejPfs2i7GivFAtq4bS0rq1EUwd/nTf+y7FT/5BtMjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=vFbIyyRV;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D141606A32E;
	Fri, 18 Dec 2026 10:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D141606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=vFbIyyRV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=vFbIyyRVv1AeTrMOUyI6VslduC0Ffbw2oPW4rxZbuLNemaW53N0ZvuuQmiAeliTWpCX7zRz0jxQWe
	 FVXRbVc1OKzmaAIPsgMOMzeKt77KcZcnR9TQgAt/1EQVEK89u8hJO8JEyZoyNf6YAgoRcPEV3iouo8
	 ZzpjtViel7Jb1IhQ=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app03-12003 (RichMail) with SMTP id 2ee36b2509a93b9-f36b8;
	Fri, 18 Dec 2026 18:23:38 +0800 (CST)
X-RM-TRANSID:2ee36b2509a93b9-f36b8
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr02-12002 (RichMail) with SMTP id 2ee26b2509a1412-28c55;
	Fri, 18 Dec 2026 18:23:38 +0800 (CST)
X-RM-TRANSID:2ee26b2509a1412-28c55
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 3/3] virtio_net: keep the XDP program across suspend
Date: Fri, 18 Dec 2026 02:23:29 -0800
Message-ID: <20261218102330.5429-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179750676860.3147.16196737272102296217@kernel.org>
References: <20261214082314.15115-4-yanhaishuang@cmss.chinamobile.com> <179750676860.3147.16196737272102296217@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both Medium issues need an XDP ndo_bpf command to run while the device
is frozen, which the review itself notes is only possible with
CONFIG_SUSPEND_FREEZER=n (powerpc). On every other configuration user
space is frozen for the whole of freeze/restore, so neither window is
reachable.

> [Medium] The new 'suspended' guard in virtnet_xdp_set() tests
> vi->frozen_xdp_prog, not whether the queues exist. Are there states
> where the queues are freed but frozen_xdp_prog is NULL?

The frozen-window cases need the config above. The remaining one is a
failed restore, and that use-after-free is pre-existing: before this
patch virtnet_xdp_set() had no suspended guard at all, and a failed
restore already leaves the device unusable (virtnet_open() failed and
the queues are torn down). This patch does not add a new reachable
state here. A dedicated "queues torn down" flag that is cleared only
after a successful restore would close the pre-existing failed-restore
path too, but that is a separate hardening change, not part of the
suspend/resume regression this patch fixes.

> [Medium] virtnet_freeze() snapshots the program in one rtnl section
> and remove_vq_common() drops it in another. Could an XDP_SETUP_PROG
> arrive in between?

Only with CONFIG_SUSPEND_FREEZER=n, as above. Taking the snapshot and
remove_vq_common() under one rtnl section would be a clean improvement,
but freeze_down() between them calls virtnet_close() and other paths
that take rtnl, so it is not a trivial move. I would rather not widen a
-net fix to cover a powerpc-only window; it can follow as a separate
patch if the maintainers want it closed.

The three High items are all marked pre-existing by the review and are
not introduced here, so I would keep them out of this fix as well.

So no change for v3 unless the maintainers prefer a respin.

Thanks,
Haishuang


