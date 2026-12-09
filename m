Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.126
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811212;
	b=F22Xt2u/0KMBD4RgTI1RFjfCChs2VT63/75g/UeFqnzl1yTTXGFmOwznoj21ZwOI8D2o
	 CaSH7HBTg+q/ZVsVMuACXUym2MBdMDMoIetp5dCd961zVpyK0k3HeNnxEBclONbdMjjaw
	 gpqV0LvbwlMl2OXQrOaBn8wp2E0MFxaGY2p/ep7b0LS/HA7W4EcDOM/a0n2VgbHPvFCWu
	 empoUgP9BvFYugBWZ4es8Oc9hlhvJ7HhpamFYZHsPixcNNQpkog5phbKkqyf7y3EsRSLg
	 TU+djHI72qp2h8ivJVHVa2tt6qP4FeidbGGeBxoZdEENPRzok8M8jQkAHkGbA7ytXOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811212;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=xxmdnTTCGJO1XwGvcTnc2xgYLIwefjYHdBDiy5m3kuM=;
	b=jVl2Jl8A1mu74cgh1nCInTxFHRwMHCnkFuxG3KfHIEaoAZivLLIeyr/kOU+Jq3Hz7bhP
	 H9J79jR5ElEoBIouoT+ltm98IuBw3m1lfYlDH7MNvOSBwYHZnPbAWj5NVL0oHfZpo0cE/
	 QN3pA8CoRrJUHf57aNzrqxwzssB4x792IWn5/PQMqthHcgdjrd4iBr/aJhZxR2Rlf9Rwa
	 IdwdA/nUi4XIh5JHFdP1NN+/gTgi79hk3ny74qFU0lqxyyNscT/iemjIEcilS4TVECmU9
	 SY2GTKtiDxmwMHjyy/rmOBtGZbBlxAqFBBq400cBbVSLAF80mzLJWkIKjAD8ll896sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=kXNraPfz;
	arc=none smtp.remote-ip=54.240.8.126
Received: from a8-126.smtp-out.amazonses.com (a8-126.smtp-out.amazonses.com [54.240.8.126])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 848C7606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 10:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 848C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=kXNraPfz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796811212;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=xxmdnTTCGJO1XwGvcTnc2xgYLIwefjYHdBDiy5m3kuM=;
	b=kXNraPfz77ZLLAJ6ZoT9E3tp0r9nf+/9A2mvKIb+FudlHFwtqWDa9Sd6e+5GyfhG
	23gDZVLLWWiEmpS3cJrng1y5V4fI6SBQbwb8rl+ZpAhf99lW3t7124e4HTCJLJZ9+4f
	urX7kul2VHWXi+efhhq3Rx5i2oA/I1C/xlDL9HQM=
From: Customer Billing <support@mslogicmx.net>
To: bpf@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8B=E2=80=8B?=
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
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a4b45aa-a155ca9a-04e0-4f29-a212-7317479d17f6-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 10:13:32 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.126

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8C=E2=80=8D
