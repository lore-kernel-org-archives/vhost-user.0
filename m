Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907608;
	b=0/ZsYJpxbCOSgTUOL2zHwnoxIlx833YX/Y+VvWjsXsgZeLEKaFlcIkpgLRK4crUpQkJq
	 q43WWz/j7q1kT7WUCOtALKbLa2mwDgOcKnYwDgqE3hrk4Bjz89iSKOW8IIuXE9CvDMc3h
	 EhvAIVHokidJH8iClF3MSy2VYM0giPb3hO3OE8EUBqU7S3sh4hcFE2C0FGGXPpIzRukMd
	 UwOmpjyOcNHXn7xBf/5Z08o0vBa4MdWgnBzLfITsHSP3c4y8zLDx2CtopWf7xux1fwssq
	 0KJm9/r0VNM0IrZxUp/XEaYt1vIDMfqTS0IkVOTN9zxk4APu8J4ItW6H3ZdQBitRt+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907608;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:Date:Subject:
	 MIME-Version:Message-Id:References:In-Reply-To:To:Cc:
	 X-Developer-Signature:X-Developer-Key:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=drVsNUSmOIvmTvx4mi4py/XV7gb/1Vz69rp5Ov0NQVk=;
	b=2CvEVUnH0h/bLagZgkfqi/+eHg7DbnqxtiscMkOdrTtEsLwIDkWZG3qsoFIqJRe+yoEh
	 a5Wo4H7kJLQbM1Qxe2zQ6zKdFa/ZcKw9weCy3sXDU6AVcmIE+EnzQtu2Ze2wsR9YfIa9j
	 Dac/xcAbw6Ghtwe6ffAPdNDkXztYhFtwTcHIXzAx/Ce2FCXo7MFTB8T3feJZVI0QWIVs/
	 Bbb35XYe4rhj9Iks9ARiBFypmIHoZN0/LzbAwhaJIfQK+gYk/9g6S3HOUFV/11J1rbW6Q
	 NkUjcWZ5s7yacqWmX+ECWH6vRvo+8bk/PlS32Es5BgkzK0T2J9jxhHqFJ/rpKk5DB6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BaZ8c7yP;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F94606A31D
	for <vhost-user@lists.linux.dev>; Thu, 10 Dec 2026 13:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F94606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BaZ8c7yP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796907608;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=drVsNUSmOIvmTvx4mi4py/XV7gb/1Vz69rp5Ov0NQVk=;
	b=BaZ8c7yPyMVvtCChhEoHltZzUS/qIl8Vj5FObJY+K7WqsEUScOufsJV8RvFa0lxc2V5Z5I
	46HiZPijuHBpPXR5Riec1n9xLG9MoU8kusOUMFl0iM13UyWBH/c69vua/imigDSHwrmsMs
	5XvmZtyU2E59TIGPU8txNe8VNuZvw28=
X-MC-Rep: binary re single
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-94-YahjAdzlO-6oJlQcNyIOlw-1; Thu,
 10 Dec 2026 13:00:01 +0000
X-MC-Unique: YahjAdzlO-6oJlQcNyIOlw-1
X-Mimecast-MFC-AGG-ID: YahjAdzlO-6oJlQcNyIOlw_1796907600
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 3DAE0188FD99;
	Thu, 10 Dec 2026 13:00:00 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 02C8E180029B;
	Thu, 10 Dec 2026 12:59:58 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Thu, 10 Dec 2026 16:59:08 +0400
Subject: [PATCH v8 12/22] docs/interop/vhost-user-gpu: document replies
X-Mailing-List: vhost-user@lists.linux.dev
List-Id: <vhost-user.lists.linux.dev>
List-Post: <mailto:vhost-user@lists.linux.dev>
List-Help: <mailto:vhost-user+help@lists.linux.dev>
List-Subscribe: <mailto:vhost-user+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:vhost-user+unsubscribe@lists.linux.dev>
List-Owner: <mailto:vhost-user+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <20261210-issue-4848-v8-12-a95201970bb0@redhat.com>
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
In-Reply-To: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 vhost-user@lists.linux.dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1513;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=r36FXO2hEG2tYtGxpjg57EATwLWIblJwPtdmKPj11SA=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGqIkXnDJBP1JoNXh8AxYWdVibKC/1sU/ynUvU
 GALCUviaACJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxqiJAAKCRDa6OEJdZac
 5Y+cD/9huIOszuK7EJFFqsFWGO1sQn8T4mqPz8zlHvN4+RWoMpC3cj66yLMdqoY2jvxDY4M7uzr
 YtdNYygYfNyNrt/091B0ZgQdZ8zUK6RlZV5UVSa3uwHvg2y+dxzpcDNlbdrlEGqhTtejEg3EmDR
 Pulhta98mGKAGFSwc51DjDeudYTjaT2Nb3ER92PTALvJ+JSGFRRGWaM2F3/8nTUYhCdil5Ps74A
 54yt1O2ekKYYeBnTgj2f+/LWrZ7BUdnWp9d52Z8KjeedcsV1SOV0Ya5NgmW7GAWNiI9hpLqwwqF
 TM32mAX302W+OCBg3Iq+BsCS3G6vPu0Vs8iO+N/SYsK6YfSVqIV3Al/dUl5Kjij1+0jWsQMf5er
 x11SZbvcvTfSg9kAIRVuszbpff0Jr+hNDOo8vfoYaE86Z2+kUbHSmYMaIjnLhkFmg12Ok828OwG
 6sj6sm83YkL0GJpfGiD33ayIRDT5c4zvfr2N2en1BEUMDlqJgmxxgkYP2Zfm7hJPtlbQ8xwo20n
 gKJVLURRqznhSQrGJ6sDYVh3L6McaszFGw4gV4UpkbPxBBDWxNHhYGMIWXtFLVNJklMuTUkEwIa
 5OHF4gAmRSfawsbC1pNV8lg6ggR9GheDSLQPnNgBPhoFiFP91BxXhqprGefApgAuP0px8C99EI6
 FzHpEct6r52h6Fw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-MFC-PROC-ID: m4sQx6OtQAH4HfEG8gfAJuPPXcLZB7-J71Hqglse_-I_1796907600
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

The protocol does not say that a request with a reply payload must
always get a reply. QEMU did not reply to GET_EDID with an invalid
scanout id, and the back-end, waiting for it, stalled its control
queue.

Require a reply to every such request, in request order, and report
errors in the reply payload, using the virtio-gpu response header type
where there is one.

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 docs/interop/vhost-user-gpu.rst | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/docs/interop/vhost-user-gpu.rst b/docs/interop/vhost-user-gpu.rst
index 0c9aafb1b46e..ef8d1c004e1e 100644
--- a/docs/interop/vhost-user-gpu.rst
+++ b/docs/interop/vhost-user-gpu.rst
@@ -205,6 +205,19 @@ requests sent before the stop may still arrive after it. The back-end
 must consume and discard them, so they are not taken for the replies to
 later requests.
 
+Replies
+-------
+
+The front-end must reply to every request that has a reply payload,
+even when the request is invalid, since the back-end may wait for it.
+The reply has the same request type, the reply flag set, and the reply
+payload documented for the request. Replies are sent in the order of
+the requests.
+
+Errors are reported in the reply payload when it allows it. For a
+virtio-gpu response structure, the ``type`` field of its header is set
+to one of the ``VIRTIO_GPU_RESP_ERR_*`` values.
+
 Message types
 -------------
 

-- 
2.56.1.663.g77904e546de3

