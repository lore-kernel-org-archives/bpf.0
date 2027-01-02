Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798853016;
	b=vKwhgyoWcdGknimFIDRn61s54VWZAzn+YhCVvSe74xXFKLfEDvVMts1rTVKmd80sr6gE
	 S7X8vOzNMgNWvpdZ0uIoOEWwCX3cDUw2viDNlz6Nq4Z2gA07UmmCIL26s3sYAa7plam9q
	 DlOxP6KyP32s51WcJmM8ErV5gsZcZtFftRitGjK3P7q1moNCQ6oPS/yp6uM+26UBudvlH
	 0VGIiCIw/iemPlj1PMlLNbSklEtQQ6aXQmw4Xa0IculDCcAnZSOFF0rPs3gM7g5WKc8XP
	 rzB8MbkO7Vz6ekzmXcpfTHFhzoa8d10yCwdQxfBd061Z0Z7p+Kuz7uEf/yfSbCOVmKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798853016;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5hGJUIKUHgtLrtkPpSwA8pXEGMr8fOtvIluVmUNibsw=;
	b=VX8jprMjkGLvaSinrhC5s7HRbyQCAqqwVy9KpRB5X5v4mjI9wDM5urWkZUXS0eRXHuX9
	 kLysfvbK9QC5YlesD6bKhNQYkwvqkmvktlrqTI6+8KO4zrV87CsArsHciR1czqiF6vooU
	 /3NQWu+2zfYS+tlz251afrIWfsELawZDEkZXRFwHfXMLxiF436hyy5odGvfhfYcx8PGdn
	 j3+mF/0iV7g5MoNqpAdcwUmErcmKYtOuerTb5WV7sz+he9WLCiEmA0F9SqpombpR2eZ+J
	 HNSSiTA0Xq93EnNpPWESRAUPZPyOIIN8lf9Y1cs/XhjEeHMiCk16oWaEFJYRiIGum+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=K9VrH8j6;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 886F5606A31F;
	Sat,  2 Jan 2027 01:23:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 886F5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=K9VrH8j6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=K9VrH8j6dP1w1Sgz8sY1I4Ra2Fpystc24SGsYccQDNwrZCG6cTOzA5ayK8M0/PmUe1Xku7fe+Q/0E
	 F36kEiV9O1idLIPWG4eu1GD3VehwtvJbjYAFdyW7XOpUN7/t6nbCN1s2r89w3a/e7nmzumLMrDDpbl
	 JSf2Gy6Mu7s2Yj9o=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app04-12004 (RichMail) with SMTP id 2ee46b38519454b-3e3df;
	Sat, 02 Jan 2027 09:23:32 +0800 (CST)
X-RM-TRANSID:2ee46b38519454b-3e3df
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr06-12006 (RichMail) with SMTP id 2ee66b38518ce4d-ff5cd;
	Sat, 02 Jan 2027 09:23:32 +0800 (CST)
X-RM-TRANSID:2ee66b38518ce4d-ff5cd
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	William Tu <u9012063@gmail.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Thomas Graf <tgraf@suug.ch>,
	Pravin B Shelar <pshelar@ovn.org>,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 0/4] gre: fix checksums and sequence numbers in collect_md mode
Date: Fri,  1 Jan 2027 17:23:20 -0800
Message-ID: <20270102012324.87438-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

GRE devices in collect_md ("external") mode mishandle the checksum and
sequence number flags of the tunnel metadata:

 1-2. GSO packets with a checksum are sent with stale bytes in the checksum
      field.
 3.   Received packets with a checksum are always dropped.
 4.   All segments of a GSO packet get the same sequence number.

Checksums are the default of act_tunnel_key and bpf_skb_set_tunnel_key(),
so two external devices can't talk to each other by default.

Tested in arm64 and x86 VMs with gre, gretap, ip6gre and ip6gretap over
veth and an emulated e1000e, also with KASAN and lockdep. gre_gso.sh,
gre_ipv6_lladdr.sh and the ipip_*_gre*.sh selftests pass.

The issues were found with the help of an AI coding assistant.

Haishuang Yan (4):
  ip_gre: take the checksum flag from the metadata for GSO
  ip6_gre: take the checksum flag from the metadata for GSO
  gre: accept checksums in collect_md mode
  gre: don't send GSO packets with a sequence number in collect_md mode

 include/net/gre.h     |  4 ++++
 net/ipv4/gre_demux.c  | 22 ++++++++++++++++++++++
 net/ipv4/ip_gre.c     |  4 +++-
 net/ipv4/ip_tunnel.c  |  4 +++-
 net/ipv6/ip6_gre.c    | 30 +++++++++++++++---------------
 net/ipv6/ip6_tunnel.c |  4 +++-
 6 files changed, 50 insertions(+), 18 deletions(-)


base-commit: a3aa9c4fb37098bc972a552399045aedb911300c
-- 
2.43.0



